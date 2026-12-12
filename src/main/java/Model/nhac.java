package Model;

public class nhac {
	private long manhac;
	private String tennhac;
	private long maloai;
	private String anh;
	private String music;
	private String music_demo;
	private String nghesi;
	private int thoi_luong;

	public nhac() {
		super();
	}

	public nhac(int manhac, String tennhac, int maloai, String anh, String music, String music_demo, String nghesi,
			int thoi_luong) {
		super();
		this.manhac = manhac;
		this.tennhac = tennhac;
		this.maloai = maloai;
		this.anh = anh;
		this.music = music;
		this.music_demo = music_demo;
		this.nghesi = nghesi;
		this.thoi_luong = thoi_luong;
	}

	// Getters and Setters
	public int getManhac() { return (int) manhac; }
	public void setManhac(long manhac) { this.manhac = manhac; }
	public String getTennhac() { return tennhac; }
	public void setTennhac(String tennhac) { this.tennhac = tennhac; }
	public int getMaloai() { return (int) maloai; }
	public void setMaloai(long maloai) { this.maloai = maloai; }
	public String getAnh() { return anh; }
	public void setAnh(String anh) { this.anh = anh; }
	public String getMusic() { return music; }
	public void setMusic(String music) { this.music = music; }
	public String getMusic_demo() { return music_demo; }
	public void setMusic_demo(String music_demo) { this.music_demo = music_demo; }
	public String getNghesi() { return nghesi; }
	public void setNghesi(String nghesi) { this.nghesi = nghesi; }
	public int getThoi_luong() { return thoi_luong; }
	public void setThoi_luong(int thoi_luong) { this.thoi_luong = thoi_luong; }
}