package Model;

import java.util.Date;

public class AdminHoaDon {
    private long mahd;
    private long makh;
    private String hoTen;
    private Date ngayLap;
    private String tenGoi;
    private int soNgay;     // Số ngày của gói (để tính hạn)
    private Date ngayHetHan; // Ngày hết hạn thực tế (nếu đã kích hoạt)
    private double tongTien;
    private int trangThai;  // 0: Chờ, 1: Đã duyệt

    // Constructor không tham số
    public AdminHoaDon() {
        super();
    }

    // Constructor đầy đủ tham số
    public AdminHoaDon(long mahd, long makh, String hoTen, Date ngayLap, String tenGoi, int soNgay,
            Date ngayHetHan, double tongTien, int trangThai) {
        this.mahd = mahd;
        this.makh = makh;
        this.hoTen = hoTen;
        this.ngayLap = ngayLap;
        this.tenGoi = tenGoi;
        this.soNgay = soNgay;
        this.ngayHetHan = ngayHetHan;
        this.tongTien = tongTien;
        this.trangThai = trangThai;
    }

    // --- GETTERS AND SETTERS ---

    public long getMahd() {
        return mahd;
    }

    public void setMahd(long mahd) {
        this.mahd = mahd;
    }

    public long getMakh() {
        return makh;
    }

    public void setMakh(long makh) {
        this.makh = makh;
    }

    public String getHoTen() {
        return hoTen;
    }

    public void setHoTen(String hoTen) {
        this.hoTen = hoTen;
    }

    public Date getNgayLap() {
        return ngayLap;
    }

    public void setNgayLap(Date ngayLap) {
        this.ngayLap = ngayLap;
    }

    public String getTenGoi() {
        return tenGoi;
    }

    public void setTenGoi(String tenGoi) {
        this.tenGoi = tenGoi;
    }

    public int getSoNgay() {
        return soNgay;
    }

    public void setSoNgay(int soNgay) {
        this.soNgay = soNgay;
    }

    public Date getNgayHetHan() {
        return ngayHetHan;
    }

    public void setNgayHetHan(Date ngayHetHan) {
        this.ngayHetHan = ngayHetHan;
    }

    public double getTongTien() {
        return tongTien;
    }

    public void setTongTien(double tongTien) {
        this.tongTien = tongTien;
    }

    public int getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(int trangThai) {
        this.trangThai = trangThai;
    }

    // Phương thức toString để hỗ trợ in dữ liệu nhanh
    @Override
    public String toString() {
        return "HoaDonAdmin [mahd=" + mahd + ", makh=" + makh + ", hoTen=" + hoTen + ", ngayLap=" + ngayLap
                + ", tenGoi=" + tenGoi + ", soNgay=" + soNgay + ", ngayHetHan=" + ngayHetHan + ", tongTien=" + tongTien
                + ", trangThai=" + trangThai + "]";
    }
}