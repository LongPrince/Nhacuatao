package Model;

public class Admin {
    private String tenDangNhap;
    private String matKhau;
    private String chucVu;
    private int quyen;

    // Constructor không tham số
    public Admin() {
        super();
    }

    // Constructor đầy đủ tham số
    public Admin(String tenDangNhap, String matKhau, String chucVu, int quyen) {
        super();
        this.tenDangNhap = tenDangNhap;
        this.matKhau = matKhau;
        this.chucVu = chucVu;
        this.quyen = quyen;
    }

    // Getters và Setters
    public String getTenDangNhap() {
        return tenDangNhap;
    }

    public void setTenDangNhap(String tenDangNhap) {
        this.tenDangNhap = tenDangNhap;
    }

    public String getMatKhau() {
        return matKhau;
    }

    public void setMatKhau(String matKhau) {
        this.matKhau = matKhau;
    }

    public String getChucVu() {
        return chucVu;
    }

    public void setChucVu(String chucVu) {
        this.chucVu = chucVu;
    }

    public int getQuyen() {
        return quyen;
    }

    public void setQuyen(int quyen) {
        this.quyen = quyen;
    }
}