package Model;

import java.util.ArrayList;

public class HoaDonBO {
    HoaDonDAO dao = new HoaDonDAO();

    // Lấy danh sách hóa đơn hiển thị ở trang quản lý
    public ArrayList<HoaDon> getLichSuGiaoDich() throws Exception {
        return dao.getLichSuGiaoDich();
    }

    // Duyệt đơn: Vừa đổi trạng thái, vừa cộng ngày VIP cho khách
    public void xuLyDuyetDon(long mahd, long makh) throws Exception {
        dao.xuLyDuyetDon(mahd, makh);
    }

    // Xóa hóa đơn (Hoặc hủy đơn)
    public void xuLyHuyDon(long mahd) throws Exception {
        dao.xoaDon(mahd);
    }

    // Tổng doanh thu tích lũy (Toàn thời gian)
    public long getTongDoanhThu() throws Exception {
        return dao.getTongDoanhThu();
    }

    /**
     * Hàm lấy doanh thu theo kỳ (Ngày, Tháng, Năm)
     * @param loai: "ngay", "thang", hoặc "nam"
     */
    public long getDoanhThuTheoLoai(String loai) throws Exception {
        return dao.getDoanhThuTheoLoai(loai);
    }
}