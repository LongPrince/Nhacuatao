package Model;

public class loai {
    private long maloai; // Đổi sang long để khớp với rs.getLong
    private String tenloai;

    // 1. Constructor không tham số (nên có)
    public loai() {
        super();
    }

    // 2. Constructor có tham số (Cái này sẽ giúp hết lỗi ở hình trên)
    public loai(long maloai, String tenloai) {
        this.maloai = maloai;
        this.tenloai = tenloai;
    }

    // 3. Getter và Setter
    public long getMaloai() {
        return maloai;
    }

    public void setMaloai(long maloai) {
        this.maloai = maloai;
    }

    public String getTenloai() {
        return tenloai;
    }

    public void setTenloai(String tenloai) {
        this.tenloai = tenloai;
    }
}