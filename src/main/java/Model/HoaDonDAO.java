package Model;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import Util.ketnoi;

public class HoaDonDAO {

    public ArrayList<HoaDon> getLichSuGiaoDich() throws Exception {
        ArrayList<HoaDon> ds = new ArrayList<>();
        Connection cn = ketnoi.getConnection();
        String sql = "SELECT h.mahd, h.makh, k.hoten, g.tengoi, h.ngaylap, h.tongtien, h.trangthai " +
                     "FROM hoadon h " +
                     "JOIN khachhang k ON h.makh = k.makh " +
                     "JOIN chitiethoadon ct ON h.mahd = ct.mahd " +
                     "JOIN goi_vip g ON ct.magoi = g.magoi " +
                     "ORDER BY h.ngaylap DESC";

        PreparedStatement cmd = cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();

        while (rs.next()) {
            HoaDon hd = new HoaDon();
            hd.setMahd(rs.getLong("mahd"));
            hd.setMakh(rs.getLong("makh"));
            hd.setHotenKhach(rs.getString("hoten"));
            hd.setTenGoi(rs.getString("tengoi"));
            hd.setNgayLap(rs.getTimestamp("ngaylap"));
            hd.setTongTien(rs.getLong("tongtien"));
            hd.setTrangThai(rs.getBoolean("trangthai"));
            ds.add(hd);
        }
        rs.close(); cmd.close(); cn.close();
        return ds;
    }

    public void xuLyDuyetDon(long mahd, long makh) throws Exception {
        Connection cn = ketnoi.getConnection();
        cn.setAutoCommit(false); 
        try {
            String sqlHD = "UPDATE hoadon SET trangthai = 1 WHERE mahd = ?";
            PreparedStatement cmd1 = cn.prepareStatement(sqlHD);
            cmd1.setLong(1, mahd);
            cmd1.executeUpdate();

            String sqlGoi = "SELECT g.so_ngay, g.magoi FROM chitiethoadon ct " +
                            "JOIN goi_vip g ON ct.magoi = g.magoi WHERE ct.mahd = ?";
            PreparedStatement cmd2 = cn.prepareStatement(sqlGoi);
            cmd2.setLong(1, mahd);
            ResultSet rs = cmd2.executeQuery();
            
            if (rs.next()) {
                int soNgay = rs.getInt("so_ngay");
                int magoi = rs.getInt("magoi");

                String sqlKH = "UPDATE khachhang SET magoi = ?, " +
                               "ngay_het_han_vip = DATEADD(DAY, ?, GETDATE()) " +
                               "WHERE makh = ?";
                PreparedStatement cmd3 = cn.prepareStatement(sqlKH);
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
            cn.setAutoCommit(true);
            cn.close();
        }
    }

    public void xoaDon(long mahd) throws Exception {
        Connection cn = ketnoi.getConnection();
        try {
            PreparedStatement cmd1 = cn.prepareStatement("DELETE FROM chitiethoadon WHERE mahd = ?");
            cmd1.setLong(1, mahd);
            cmd1.executeUpdate();

            PreparedStatement cmd2 = cn.prepareStatement("DELETE FROM hoadon WHERE mahd = ?");
            cmd2.setLong(1, mahd);
            cmd2.executeUpdate();
        } finally {
            cn.close();
        }
    }
    
    // --- CÁC HÀM THỐNG KÊ ---

    // 1. Tổng doanh thu tất cả (Dùng cho trang Quản lý hóa đơn)
    public long getTongDoanhThu() throws Exception {
        long tong = 0;
        Connection cn = ketnoi.getConnection();
        String sql = "SELECT SUM(tongtien) FROM hoadon WHERE trangthai = 1";
        PreparedStatement cmd = cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        if (rs.next()) tong = rs.getLong(1);
        cn.close();
        return tong;
    }

    // 2. Doanh thu theo loại (Dùng cho 3 ô Ngày, Tháng, Năm ở AdminHome)
    public long getDoanhThuTheoLoai(String loai) throws Exception {
        long tong = 0;
        Connection cn = ketnoi.getConnection();
        // Gọi Procedure proc_ThongKeDoanhThu đã tạo trong SQL
        CallableStatement cstmt = cn.prepareCall("{call proc_ThongKeDoanhThu(?)}");
        cstmt.setString(1, loai); 
        ResultSet rs = cstmt.executeQuery();
        
        if (rs.next()) {
            tong = rs.getLong("DoanhThu");
        }
        
        rs.close(); cstmt.close(); cn.close();
        return tong;
    }
    //THANH TOÁN NGÂN HÀNG
    public void updateBankData(String maGDTamThoi, String maGDThatTuBank, String noiDungThat) throws Exception {
        Connection cn = ketnoi.getConnection();
        // Cập nhật dữ liệu thật từ ngân hàng vào 2 cột bạn đã chuẩn bị
        String sql = "UPDATE hoadon SET ma_giao_dich = ?, noi_dung_ck = ? "
                   + "WHERE ma_giao_dich = ? AND trangthai = 0";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, maGDThatTuBank); // Ví dụ: FT2400123...
        cmd.setString(2, noiDungThat);    // Ví dụ: NAPVIP10
        cmd.setString(3, maGDTamThoi);   // Dùng mã tạm thời làm chìa khóa để tìm đúng đơn
        
        cmd.executeUpdate();
        cn.close();
    }
    public boolean checkBankDataExisted(String maGDTam) throws Exception {
        Connection cn = Util.ketnoi.getConnection();
        // Tìm hóa đơn có nội dung CK khớp nhưng mã giao dịch đã được cập nhật (không còn là mã tạm)
        // Hoặc đơn giản là kiểm tra xem bản ghi đó có tồn tại với trạng thái vẫn là 0 nhưng đã có thông tin ngân hàng
        String sql = "SELECT * FROM hoadon WHERE noi_dung_ck = ? AND ma_giao_dich <> noi_dung_ck";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, maGDTam);
        ResultSet rs = cmd.executeQuery();
        boolean exists = rs.next();
        cn.close();
        return exists;
    }
}