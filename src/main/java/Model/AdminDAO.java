package Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import Util.ketnoi; // Sử dụng class kết nối cũ của bạn

public class AdminDAO {

    // Hàm kiểm tra đăng nhập
    // Trả về đối tượng Admin nếu đúng, null nếu sai
    public Admin kTraDangNhap(String tenDn, String matKhau) throws Exception {
        Connection cn = ketnoi.getConnection();
        
        // SQL query dựa trên tên cột trong ảnh bạn gửi
        String sql = "SELECT * FROM admin WHERE tendangnhap = ? AND matkhau = ?";
        
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setString(1, tenDn);
        cmd.setString(2, matKhau);
        
        ResultSet rs = cmd.executeQuery();
        Admin ad = null;
        
        if (rs.next()) {
            // Lấy dữ liệu từ ResultSet map vào đối tượng Admin
            String user = rs.getString("tendangnhap");
            String pass = rs.getString("matkhau"); // Lưu ý: thực tế nên mã hóa, nhưng ở đây ta lấy text thường theo data mẫu
            String chucvu = rs.getString("chucvu"); // Cột nvarchar
            int quyen = rs.getInt("quyen");
            
            ad = new Admin(user, pass, chucvu, quyen);
        }
        
        rs.close();
        cmd.close();
        cn.close();
        
        return ad;
    }
}