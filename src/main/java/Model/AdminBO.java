package Model;

public class AdminBO {
    AdminDAO adminDao = new AdminDAO();

    public Admin kTraDangNhap(String tenDn, String matKhau) throws Exception {
        // Có thể thêm logic kiểm tra dữ liệu đầu vào ở đây nếu cần (ví dụ: không được để trống)
        return adminDao.kTraDangNhap(tenDn, matKhau);
    }
}