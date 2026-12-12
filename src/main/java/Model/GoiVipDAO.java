package Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import Util.ketnoi;

public class GoiVipDAO {

    public ArrayList<GoiVip> getAllGoi() throws Exception {
        ArrayList<GoiVip> ds = new ArrayList<>();
        // 1. Kết nối
        Connection cn = ketnoi.getConnection();
        // 2. Thiết lập SQL
        String sql = "SELECT * FROM goi_vip ORDER BY gia ASC";
        PreparedStatement cmd = cn.prepareStatement(sql);
        // 3. Thực thi
        ResultSet rs = cmd.executeQuery();
        // 4. Duyệt kết quả
        while (rs.next()) {
            ds.add(new GoiVip(
                rs.getInt("magoi"),
                rs.getString("tengoi"),
                rs.getInt("so_ngay"),
                rs.getLong("gia")
            ));
        }
        // 5. Đóng kết nối
        rs.close(); 
        cmd.close();
        cn.close();
        return ds;
    }

    // --- BỔ SUNG CÁC HÀM QUẢN TRỊ ---

    public int themGoi(String tengoi, int so_ngay, long gia) throws Exception {
        // 1. Kết nối
        Connection cn = ketnoi.getConnection();
        // 2. SQL (magoi thường là Identity nên không cần chèn)
        String sql = "INSERT INTO goi_vip(tengoi, so_ngay, gia) VALUES (?, ?, ?)";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, tengoi);
        cmd.setInt(2, so_ngay);
        cmd.setLong(3, gia);
        // 3. Thực thi
        int kq = cmd.executeUpdate();
        // 4 & 5. Đóng kết nối
        cmd.close();
        cn.close();
        return kq;
    }

    public int suaGoi(int magoi, String tengoi, int so_ngay, long gia) throws Exception {
        // 1. Kết nối
        Connection cn = ketnoi.getConnection();
        // 2. SQL
        String sql = "UPDATE goi_vip SET tengoi = ?, so_ngay = ?, gia = ? WHERE magoi = ?";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, tengoi);
        cmd.setInt(2, so_ngay);
        cmd.setLong(3, gia);
        cmd.setInt(4, magoi);
        // 3. Thực thi
        int kq = cmd.executeUpdate();
        // 4 & 5. Đóng kết nối
        cmd.close();
        cn.close();
        return kq;
    }

    public int xoaGoi(int magoi) throws Exception {
        // 1. Kết nối
        Connection cn = ketnoi.getConnection();
        // 2. SQL
        String sql = "DELETE FROM goi_vip WHERE magoi = ?";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setInt(1, magoi);
        // 3. Thực thi
        int kq = cmd.executeUpdate();
        // 4 & 5. Đóng kết nối
        cmd.close();
        cn.close();
        return kq;
    }
}