package Model;

import java.sql.Timestamp;

public class HoaDon {
    private long mahd;
    private long makh;         // <--- BỔ SUNG TRƯỜNG NÀY
    private String hotenKhach; 
    private String tenGoi;     
    private Timestamp ngayLap;
    private long tongTien;
    private boolean trangThai; 
    private String ma_giao_dich; // Cột mới
    private String noi_dung_ck;  // Cột mới
    private String hoten;

    public HoaDon() {
    }

    // Cập nhật Constructor đầy đủ
    public HoaDon(long mahd, long makh, String hotenKhach, String tenGoi, Timestamp ngayLap, long tongTien, boolean trangThai) {
        this.mahd = mahd;
        this.makh = makh;
        this.hotenKhach = hotenKhach;
        this.tenGoi = tenGoi;
        this.ngayLap = ngayLap;
        this.tongTien = tongTien;
        this.trangThai = trangThai;
        this.ma_giao_dich = ma_giao_dich;
        this.noi_dung_ck = noi_dung_ck;
        this.hoten = hoten;
        
    }

    // Getter & Setter cho makh
    public long getMakh() { return makh; }
    public void setMakh(long makh) { this.makh = makh; }

    public long getMahd() { return mahd; }
    public void setMahd(long mahd) { this.mahd = mahd; }

    public String getHotenKhach() { return hotenKhach; }
    public void setHotenKhach(String hotenKhach) { this.hotenKhach = hotenKhach; }

    public String getTenGoi() { return tenGoi; }
    public void setTenGoi(String tenGoi) { this.tenGoi = tenGoi; }

    public Timestamp getNgayLap() { return ngayLap; }
    public void setNgayLap(Timestamp ngayLap) { this.ngayLap = ngayLap; }

    public long getTongTien() { return tongTien; }
    public void setTongTien(long tongTien) { this.tongTien = tongTien; }

    public boolean isTrangThai() { return trangThai; }
    public void setTrangThai(boolean trangThai) { this.trangThai = trangThai; }
    public String getMa_giao_dich() { return ma_giao_dich; }
    public void setMa_giao_dich(String ma_giao_dich) { this.ma_giao_dich = ma_giao_dich; }
    public String getNoi_dung_ck() { return noi_dung_ck; }
}