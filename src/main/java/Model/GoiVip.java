package Model;

public class GoiVip {
    private int magoi;
    private String tengoi;
    private int songay; // Map với cột so_ngay
    private long gia;

    public GoiVip() {}

    public GoiVip(int magoi, String tengoi, int songay, long gia) {
        this.magoi = magoi;
        this.tengoi = tengoi;
        this.songay = songay;
        this.gia = gia;
    }

    // Getter và Setter
    public int getMagoi() { return magoi; }
    public void setMagoi(int magoi) { this.magoi = magoi; }

    public String getTengoi() { return tengoi; }
    public void setTengoi(String tengoi) { this.tengoi = tengoi; }

    public int getSongay() { return songay; }
    public void setSongay(int songay) { this.songay = songay; }

    public long getGia() { return gia; }
    public void setGia(long gia) { this.gia = gia; }
}