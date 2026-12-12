package Model;
import java.util.Date;
import java.sql.Timestamp;

public class khachhang {
    private long makh;
    private String hoten;
    private String sdt;
    private String email;
    private String tendn;
    private String mk; // Biến này dùng để chứa giá trị từ cột 'mk'
    private Timestamp ngay_het_han_vip;

    public khachhang() {}

    public khachhang(long makh, String hoten, String sdt, String email, String tendn, String matkhau, Timestamp ngay_het_han_vip) {
        this.makh = makh;
        this.hoten = hoten;
        this.sdt = sdt;
        this.email = email;
        this.tendn = tendn;
        this.mk = matkhau;
        this.ngay_het_han_vip = ngay_het_han_vip;
    }

    // Getter và Setter
    public long getMakh() { return makh; }
    public void setMakh(long makh) { this.makh = makh; }

    public String getHoten() { return hoten; }
    public void setHoten(String hoten) { this.hoten = hoten; }

    public String getSdt() { return sdt; }
    public void setSdt(String sdt) { this.sdt = sdt; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getTendn() { return tendn; }
    public void setTendn(String tendn) { this.tendn = tendn; }

    public String getMatkhau() { return mk; }
    public void setMatkhau(String matkhau) { this.mk = matkhau; }

    public Timestamp getNgay_het_han_vip() { return ngay_het_han_vip; }
    
    public void setNgay_het_han_vip(Timestamp ngay_het_han_vip) { this.ngay_het_han_vip = ngay_het_han_vip; }
 // --- HÀM QUAN TRỌNG: Kiểm tra xem user có phải VIP không ---
    // Hàm này giúp bạn check trên JSP cực dễ: ${kh.vip}
    public boolean isVip() {
        if (this.ngay_het_han_vip == null) {
            return false;
        }
        Date now = new Date();
        // Trả về true nếu ngày hết hạn nằm sau thời điểm hiện tại
        return this.ngay_het_han_vip.after(now);
    }
}
