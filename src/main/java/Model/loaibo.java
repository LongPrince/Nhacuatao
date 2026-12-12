package Model;

import java.util.ArrayList;

public class loaibo {
	loaidao ldao = new loaidao();
	ArrayList<loai> ds;

	// Hàm lấy toàn bộ danh sách loại
	public ArrayList<loai> getloai() throws Exception {
		ds = ldao.getloai();
		return ds;
	}

	// Hàm tìm kiếm loại theo tên (xử lý logic trên RAM)
	public ArrayList<loai> TimKiem(String key) throws Exception {
		ArrayList<loai> tam = new ArrayList<loai>();
		for (loai l : ds) {
			if (l.getTenloai().toLowerCase().contains(key.toLowerCase())) {
				tam.add(l);
			}
		}
		return tam;
	}
	public int themLoai(String tenloai) throws Exception {
        return ldao.themLoai(tenloai);
    }

    public int suaLoai(long maloai, String tenloai) throws Exception {
        return ldao.suaLoai(maloai, tenloai);
    }

    public int xoaLoai(long maloai) throws Exception {
        return ldao.xoaLoai(maloai);
    }
}