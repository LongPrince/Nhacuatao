package Model;

import java.util.ArrayList;
import java.util.Map;

public class nhacbo {
	nhacdao ndao = new nhacdao();
	ArrayList<nhac> ds;

	// 1. Lấy tất cả nhạc (Tải dữ liệu từ DAO)
	public ArrayList<nhac> getnhac() throws Exception {
		ds = ndao.getnhac();
		return ds;
	}

	// 2. Lấy nhạc theo loại (Fix kiểu long và kiểm tra null)
	public ArrayList<nhac> LayTheoLoai(long maloai) throws Exception {
		// Nếu ds chưa được nạp, gọi getnhac()
		if (ds == null)
			getnhac();

		ArrayList<nhac> tam = new ArrayList<nhac>();
		for (nhac n : ds) {
			// Fix kiểu dữ liệu long cho maloai để khớp với DAO
			if (n.getMaloai() == maloai) {
				tam.add(n);
			}
		}
		return tam;
	}

	// 3. Tìm kiếm theo tên nhạc hoặc tên nghệ sĩ
	public ArrayList<nhac> TimKiem(String key) throws Exception {
		if (ds == null)
			getnhac();

		ArrayList<nhac> tam = new ArrayList<nhac>();
		if (key == null)
			return ds;

		String k = key.toLowerCase().trim();
		for (nhac n : ds) {
			if (n.getTennhac().toLowerCase().contains(k) || n.getNghesi().toLowerCase().contains(k)) {
				tam.add(n);
			}
		}
		return tam;
	}

	// 4. Thống kê tổng quan (Dành cho trang Admin)
	// Gọi trực tiếp từ DAO vì thống kê luôn cần số liệu mới nhất từ DB
	public Map<String, Integer> getThongKeTongQuan() throws Exception {
		return ndao.getThongKeTongQuan();
	}

	// 5. Lấy danh sách nhạc có JOIN (Dành cho bảng Admin)
	public ArrayList<nhac> getDSNhacAdmin() throws Exception {
		return ndao.getDSNhac();
	}

	public int xoaNhac(long manhac) throws Exception {
		return ndao.xoaNhac(manhac);
	}

	public int suaNhac(long manhac, String tennhac, long maloai, String anh, String music, String music_demo,
			String nghesi, int thoi_luong) throws Exception {
		return ndao.suaNhac(manhac, tennhac, maloai, anh, music, music_demo, nghesi, thoi_luong);
	}

	public nhac getByID(long manhac) throws Exception {
		return ndao.getByID(manhac);
	}
	public int themNhac(String tennhac, long maloai, String anh, 
            String music, String music_demo, String nghesi, int thoi_luong) throws Exception {
return ndao.themNhac(tennhac, maloai, anh, music, music_demo, nghesi, thoi_luong);
}
}