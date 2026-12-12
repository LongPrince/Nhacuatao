package Model;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.LinkedHashMap;
import java.util.Map;

import Util.ketnoi;

public class chitiethddao {

    // Phương thức thêm chi tiết hóa đơn
    public int Them(int mahd, int magoi, long dongia) throws Exception {
        Connection cn = ketnoi.getConnection();
        
        // Tên bảng và cột khớp chính xác với sơ đồ: mahd, magoi, dongia
        String sql = "INSERT INTO chitiethoadon(mahd, magoi, dongia) VALUES (?, ?, ?)";
        PreparedStatement cmd = cn.prepareStatement(sql);
        cmd.setInt(1, mahd);
        cmd.setInt(2, magoi);
        cmd.setLong(3, dongia);
        
        int kq = cmd.executeUpdate();
        
        cmd.close();
        cn.close();
        return kq;
    }

    // Phương thức lấy dữ liệu biểu đồ (Đã tách riêng ra khỏi phương thức Them)
    public Map<String, Integer> getDataBieuDoGoiVip() throws Exception {
        Map<String, Integer> map = new LinkedHashMap<>();
        Connection cn = ketnoi.getConnection();
        
        // Gọi thủ tục: proc_ThongKeGoiVip
        String sql = "{call proc_ThongKeGoiVip}";
        CallableStatement cstmt = cn.prepareCall(sql);
        ResultSet rs = cstmt.executeQuery();
        
        while (rs.next()) {
            // Đảm bảo tên cột "TenGoi" và "SoLuotDangKy" khớp với ResultSet của Procedure
            map.put(rs.getString("TenGoi"), rs.getInt("SoLuotDangKy"));
        }
        
        rs.close();
        cstmt.close();
        cn.close();
        return map;
    }
}