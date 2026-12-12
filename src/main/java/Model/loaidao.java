package Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import Util.ketnoi;

public class loaidao {
    
    // Giữ nguyên hàm getloai theo phong cách 1,2,3,4,5 của bạn
    public ArrayList<loai> getloai() throws Exception {
        ArrayList<loai> ds = new ArrayList<loai>();
        
        // 1. Kết nối vào CSDL
        Connection cn = ketnoi.getConnection();
        
        // 2. Thiết lập câu lệnh SQL
        String sql = "SELECT * FROM loai";
        PreparedStatement cmd = cn.prepareStatement(sql);
        
        // 3. Thực thi câu lệnh
        ResultSet rs = cmd.executeQuery();
        
        // 4. Duyệt kết quả và đổ vào ArrayList
        while (rs.next()) {
            // Lưu ý: Nếu lớp loai của bạn dùng String thì giữ getString, 
            // nếu dùng long thì sửa thành getLong
            long maloai = rs.getLong("maloai");
            String tenloai = rs.getString("tenloai");
            ds.add(new loai(maloai, tenloai));
        }
        
        // 5. Đóng kết nối
        rs.close();
        cmd.close(); // Nên đóng thêm cmd
        cn.close();
        
        return ds;
    }

    // --- CÁC THÀNH PHẦN QUẢN TRỊ (VIẾT THEO PHONG CÁCH TRÊN) ---

    public int themLoai(String tenloai) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "INSERT INTO loai(tenloai) VALUES (?)";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, tenloai);
        
        int kq = cmd.executeUpdate();
        
        cmd.close();
        cn.close();
        return kq;
    }

    public int suaLoai(long maloai, String tenloai) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "UPDATE loai SET tenloai = ? WHERE maloai = ?";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, tenloai);
        cmd.setLong(2, maloai);
        
        int kq = cmd.executeUpdate();
        
        cmd.close();
        cn.close();
        return kq;
    }

    public int xoaLoai(long maloai) throws Exception {
        Connection cn = ketnoi.getConnection();
        String sql = "DELETE FROM loai WHERE maloai = ?";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setLong(1, maloai);
        
        int kq = cmd.executeUpdate();
        
        cmd.close();
        cn.close();
        return kq;
    }
}