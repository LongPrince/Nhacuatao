package Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import Util.ketnoi; // Hoặc class kết nối DB của bạn

public class AdminHoaDonDAO {

    // 1. Lấy danh sách hiển thị
    public ArrayList<AdminHoaDon> getDanhSachHoaDon() throws Exception {
        ArrayList<AdminHoaDon> ds = new ArrayList<>();
        Connection cn = ketnoi.getConnection(); // Hàm lấy kết nối
        
        // Join 4 bảng để lấy dữ liệu
        String sql = "SELECT h.mahd, k.makh, k.hoten, h.ngaylap, h.tongtien, h.trangthai, " +
                     "       g.tengoi, g.so_ngay, k.ngay_het_han_vip " +
                     "FROM hoadon h " +
                     "JOIN khachhang k ON h.makh = k.makh " +
                     "JOIN chitiethoadon c ON h.mahd = c.mahd " +
                     "JOIN goi_vip g ON c.magoi = g.magoi " +
                     "ORDER BY h.mahd DESC"; // Mới nhất lên đầu
        
        PreparedStatement cmd = cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        while(rs.next()) {
            ds.add(new AdminHoaDon(
                rs.getLong("mahd"),
                rs.getLong("makh"),
                rs.getString("hoten"),
                rs.getDate("ngaylap"),
                rs.getString("tengoi"),
                rs.getInt("so_ngay"),
                rs.getDate("ngay_het_han_vip"), // Lấy ngày hết hạn hiện tại của khách
                rs.getDouble("tongtien"),
                rs.getInt("trangthai")
            ));
        }
        rs.close(); cn.close();
        return ds;
    }

    // 2. Kích hoạt VIP (Chỉ update nếu đúng logic)
    public void kichHoatVip(long mahd, long makh) throws Exception {
        Connection cn = ketnoi.getConnection();
        
        // B1: Lấy thông tin gói từ hóa đơn này
        String sqlGet = "SELECT g.magoi, g.so_ngay FROM chitiethoadon c " +
                        "JOIN goi_vip g ON c.magoi = g.magoi WHERE c.mahd = ?";
        PreparedStatement cmdGet = cn.prepareStatement(sqlGet);
        cmdGet.setLong(1, mahd);
        ResultSet rs = cmdGet.executeQuery();
        
        if (rs.next()) {
            int magoi = rs.getInt("magoi");
            int soNgay = rs.getInt("so_ngay");
            
            // B2: Update Khách Hàng (Set gói + Cộng ngày hết hạn từ hôm nay)
            String sqlUpdateK = "UPDATE khachhang SET magoi = ?, " +
                                "ngay_het_han_vip = DATEADD(day, ?, GETDATE()) " +
                                "WHERE makh = ?";
            PreparedStatement cmdK = cn.prepareStatement(sqlUpdateK);
            cmdK.setInt(1, magoi);
            cmdK.setInt(2, soNgay);
            cmdK.setLong(3, makh);
            cmdK.executeUpdate();
            
            // B3: Update Hóa Đơn -> trangthai = 1
            String sqlUpdateH = "UPDATE hoadon SET trangthai = 1 WHERE mahd = ?";
            PreparedStatement cmdH = cn.prepareStatement(sqlUpdateH);
            cmdH.setLong(1, mahd);
            cmdH.executeUpdate();
        }
        
        rs.close(); cn.close();
    }

    // 3. Hủy hóa đơn
    public void huyHoaDon(long mahd) throws Exception {
        Connection cn = ketnoi.getConnection();
        // Xóa chi tiết trước
        String sql1 = "DELETE FROM chitiethoadon WHERE mahd = ?";
        PreparedStatement cmd1 = cn.prepareStatement(sql1);
        cmd1.setLong(1, mahd);
        cmd1.executeUpdate();
        
        // Xóa hóa đơn sau
        String sql2 = "DELETE FROM hoadon WHERE mahd = ?";
        PreparedStatement cmd2 = cn.prepareStatement(sql2);
        cmd2.setLong(1, mahd);
        cmd2.executeUpdate();
        cn.close();
    }
}