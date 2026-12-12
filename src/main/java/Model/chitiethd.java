package Model;

public class chitiethd {
    private int macthd;
    private int mahd;
    private int magoi;
    private long dongia;

    public chitiethd() {
        super();
    }

    public chitiethd(int macthd, int mahd, int magoi, long dongia) {
        super();
        this.macthd = macthd;
        this.mahd = mahd;
        this.magoi = magoi;
        this.dongia = dongia;
    }

    // Getters and Setters
    public int getMacthd() { return macthd; }
    public void setMacthd(int macthd) { this.macthd = macthd; }

    public int getMahd() { return mahd; }
    public void setMahd(int mahd) { this.mahd = mahd; }

    public int getMagoi() { return magoi; }
    public void setMagoi(int magoi) { this.magoi = magoi; }

    public long getDongia() { return dongia; }
    public void setDongia(long dongia) { this.dongia = dongia; }
}