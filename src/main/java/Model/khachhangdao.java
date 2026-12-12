package Model;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement; // Cần dùng java.sql.Statement cho RETURN_GENERATED_KEYS
import java.util.ArrayList;

import Util.ketnoi;

public class khachhangdao {
    
    // 1. Tìm khách hàng theo TÊN ĐĂNG NHẬP
    public khachhang getKhachHang(String tendn) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "SELECT makh, hoten, sdt, email, tendn, mk, ngay_het_han_vip FROM khachhang WHERE tendn = ?";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, tendn);
        
        ResultSet rs = cmd.executeQuery();
        khachhang kh = null;
        if (rs.next()) {
            kh = new khachhang(
                rs.getLong("makh"),
                rs.getString("hoten"),
                rs.getString("sdt"),
                rs.getString("email"),
                rs.getString("tendn"),
                rs.getString("mk"), 
                rs.getTimestamp("ngay_het_han_vip")
            );
        }
        rs.close(); cmd.close(); cn.close();
        return kh;
    }

    // 2. Tìm khách hàng theo ID
    public khachhang getKhachHang(long makh) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "SELECT makh, hoten, sdt, email, tendn, mk, ngay_het_han_vip FROM khachhang WHERE makh = ?";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setLong(1, makh);
        
        ResultSet rs = cmd.executeQuery();
        khachhang kh = null;
        if (rs.next()) {
            kh = new khachhang(
                rs.getLong("makh"), rs.getString("hoten"), rs.getString("sdt"),
                rs.getString("email"), rs.getString("tendn"), rs.getString("mk"), 
                rs.getTimestamp("ngay_het_han_vip")
            );
        }
        rs.close(); cmd.close(); cn.close();
        return kh;
    }

    // 3. Đăng ký tài khoản mới
    public int Them(String hoten, String sdt, String email, String tendn, String hashedPass) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "INSERT INTO khachhang(hoten, sdt, email, tendn, mk) VALUES (?,?,?,?,?)";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, hoten);
        cmd.setString(2, sdt);
        cmd.setString(3, email);
        cmd.setString(4, tendn);
        cmd.setString(5, hashedPass);
        
        
        int kq = cmd.executeUpdate();
        cmd.close(); cn.close();
        return kq;
    }

    // 4. Kiểm tra gói VIP đang dùng 
    public int getGoiVipDangDung(long makh) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "{call Proc_CheckVipStatus(?)}";
        CallableStatement cs = cn.prepareCall(sql);
        cs.setLong(1, makh);
        ResultSet rs = cs.executeQuery();
        
        int currentMagoi = 0;
        if (rs.next()) {
            if (rs.getBoolean("is_vip")) {
                currentMagoi = rs.getInt("current_magoi");
            }
        }
        rs.close(); cs.close(); cn.close();
        return currentMagoi;
    }

    // 5. Kiểm tra hóa đơn chờ duyệt
    public boolean hasPendingInvoice(long makh) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "SELECT COUNT(*) FROM hoadon WHERE makh = ? AND trangthai = 0";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setLong(1, makh);
        ResultSet rs = cmd.executeQuery();
        boolean check = false;
        if (rs.next()) {
            check = rs.getInt(1) > 0;
        }
        rs.close(); cmd.close(); cn.close();
        return check;
    }

    // 6. Mua gói VIP (Tạo đơn chờ duyệt)
 // Thêm tham số String description vào cuối
    public void muaGoiVip(long makh, int magoi, long gia, String description) throws Exception {
        Connection cn = ketnoi.getConnection();
        cn.setAutoCommit(false); 
        try {
            // 1. Thêm description vào bảng hoadon (Lưu vào cả 2 cột để đối soát)
            String sqlHD = "INSERT INTO hoadon(makh, ngaylap, tongtien, trangthai, ma_giao_dich, noi_dung_ck) "
                         + "VALUES(?, GETDATE(), ?, 0, ?, ?)";
            
            // Sử dụng Statement.RETURN_GENERATED_KEYS để lấy ID hóa đơn vừa tạo
            PreparedStatement cmdHD = cn.prepareStatement(sqlHD, java.sql.Statement.RETURN_GENERATED_KEYS);
            cmdHD.setLong(1, makh);
            cmdHD.setLong(2, gia);
            cmdHD.setString(3, description); // Lưu mã tạm vào ma_giao_dich
            cmdHD.setString(4, description); // Lưu mã tạm vào noi_dung_ck
            cmdHD.executeUpdate();

            long mahd = 0;
            ResultSet rs = cmdHD.getGeneratedKeys();
            if (rs.next()) { 
                mahd = rs.getLong(1); 
            }
            rs.close(); 
            cmdHD.close();

            // 2. Thêm vào chi tiết hóa đơn
            if (mahd > 0) {
                String sqlCT = "INSERT INTO chitiethoadon(mahd, magoi, dongia) VALUES(?, ?, ?)";
                PreparedStatement cmdCT = cn.prepareStatement(sqlCT);
                cmdCT.setLong(1, mahd);
                cmdCT.setInt(2, magoi);
                cmdCT.setLong(3, gia);
                cmdCT.executeUpdate();
                cmdCT.close();
            }
            
            cn.commit();
            System.out.println("Đã lưu hóa đơn chờ duyệt với mã nội dung: " + description);
        } catch (Exception e) {
            cn.rollback();
            throw e;
        } finally {
            cn.setAutoCommit(true);
            cn.close();
        }
    }

    // 7. Hàm dành cho ADMIN duyệt hóa đơn
    public void adminDuyetHoaDon(long mahd) throws Exception {
        Connection cn = ketnoi.getConnection();
        cn.setAutoCommit(false);
        try {
            String sql1 = "UPDATE hoadon SET trangthai = 1 WHERE mahd = ?";
            PreparedStatement cmd1 = cn.prepareStatement(sql1);
            cmd1.setLong(1, mahd);
            cmd1.executeUpdate();

            String sql2 = "SELECT h.makh, ct.magoi, g.songay FROM hoadon h " +
                         "JOIN chitiethoadon ct ON h.mahd = ct.mahd " +
                         "JOIN goivip g ON ct.magoi = g.magoi WHERE h.mahd = ?";
            PreparedStatement cmd2 = cn.prepareStatement(sql2);
            cmd2.setLong(1, mahd);
            ResultSet rs = cmd2.executeQuery();

            if (rs.next()) {
                long makh = rs.getLong("makh");
                int magoi = rs.getInt("magoi");
                int soNgay = rs.getInt("songay");

                String sql3 = "UPDATE khachhang SET magoi = ?, " +
                             "ngay_het_han_vip = DATEADD(DAY, ?, GETDATE()) WHERE makh = ?";
                PreparedStatement cmd3 = cn.prepareStatement(sql3);
                cmd3.setInt(1, magoi);
                cmd3.setInt(2, soNgay);
                cmd3.setLong(3, makh);
                cmd3.executeUpdate();
            }
            cn.commit();
        } catch (Exception e) {
            cn.rollback();
            throw e;
        } finally {
            cn.close();
        }
    }
 // Lấy danh sách tất cả khách hàng
    public ArrayList<khachhang> getall() throws Exception {
        ArrayList<khachhang> ds = new ArrayList<>();
        Connection cn = ketnoi.getConnection();
        String sql = "SELECT makh, hoten, sdt, email, tendn, mk, ngay_het_han_vip FROM khachhang";
        PreparedStatement cmd = cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        while (rs.next()) {
            ds.add(new khachhang(
                rs.getLong("makh"), rs.getString("hoten"), rs.getString("sdt"),
                rs.getString("email"), rs.getString("tendn"), rs.getString("mk"), 
                rs.getTimestamp("ngay_het_han_vip")
            ));
        }
        rs.close(); cmd.close(); cn.close();
        return ds;
    }

    // Xóa khách hàng
    public int xoa(long makh) throws Exception {
        Connection cn = ketnoi.getConnection();
        // Lưu ý: Nếu có khóa ngoại ở bảng hoadon
        String sql = "DELETE FROM khachhang WHERE makh = ?";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setLong(1, makh);
        int kq = cmd.executeUpdate();
        cmd.close(); cn.close();
        return kq;
    }
    
 // Hàm cập nhật dữ liệu từ Ngân hàng vào 2 cột ma_giao_dich và noi_dung_ck
    public boolean updateBankData(String bankTrxId, String description) throws Exception {
        Connection cn = ketnoi.getConnection();
        // Chúng ta cập nhật mã giao dịch thật và đổi trạng thái sang 1 (đã thanh toán)
        // Dựa trên nội dung chuyển khoản khớp với description từ PayOS
        String sql = "UPDATE hoadon SET ma_giao_dich = ?, trangthai = 1 WHERE noi_dung_ck = ?";
        
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, bankTrxId);
        cmd.setString(2, description);
        
        int rows = cmd.executeUpdate();
        cn.close();
        return rows > 0;
    }
    public boolean isPaymentReceived(String maGD) throws Exception {
        Connection cn = ketnoi.getConnection();
        // Tìm hóa đơn có nội dung khớp nhưng mã giao dịch đã bị Webhook ghi đè (không còn trùng với nội dung)
        String sql = "SELECT * FROM hoadon WHERE noi_dung_ck = ? AND ma_giao_dich <> noi_dung_ck";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, maGD);
        ResultSet rs = cmd.executeQuery();
        boolean result = rs.next();
        cn.close();
        return result;
    }
}