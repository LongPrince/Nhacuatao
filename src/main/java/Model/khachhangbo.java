package Model;

import java.util.ArrayList;

public class khachhangbo {
    khachhangdao khdao = new khachhangdao();

    // Lấy thông tin khách hàng theo tên đăng nhập
    public khachhang getKhachHang(String tendn) throws Exception {
        return khdao.getKhachHang(tendn);
    }

    public int ThemKhachHang(String hoten, String sdt, String email, String tendn, String mk) throws Exception {
        return khdao.Them(hoten, sdt, email, tendn, mk);
    }
    public ArrayList<khachhang> getall() throws Exception {
        return khdao.getall();
    }

    public int xoa(long makh) throws Exception {
        return khdao.xoa(makh);
    }
}