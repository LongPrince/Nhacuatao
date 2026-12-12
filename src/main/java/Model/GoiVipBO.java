package Model;

import java.util.ArrayList;

public class GoiVipBO {
    private GoiVipDAO gdao = new GoiVipDAO();
    private ArrayList<GoiVip> ds;

    /**
     * Lấy toàn bộ danh sách gói VIP
     */
    public ArrayList<GoiVip> getGoiVip() throws Exception {
        ds = gdao.getAllGoi();
        return ds;
    }

    /**
     * THÊM GÓI VIP MỚI
     */
    public int themGoi(String tengoi, int so_ngay, long gia) throws Exception {
        return gdao.themGoi(tengoi, so_ngay, gia);
    }

    /**
     * CẬP NHẬT GÓI VIP
     */
    public int suaGoi(int magoi, String tengoi, int so_ngay, long gia) throws Exception {
        return gdao.suaGoi(magoi, tengoi, so_ngay, gia);
    }

    /**
     * XÓA GÓI VIP
     */
    public int xoaGoi(int magoi) throws Exception {
        return gdao.xoaGoi(magoi);
    }

    /**
     * Tìm kiếm gói VIP theo mã gói trong danh sách đã load
     */
    public GoiVip timTheoMa(int magoi) throws Exception {
        if (ds == null) {
            getGoiVip(); 
        }
        for (GoiVip g : ds) {
            if (g.getMagoi() == magoi) {
                return g;
            }
        }
        return null;
    }

    /**
     * Lọc các gói theo giá tối đa
     */
    public ArrayList<GoiVip> filterTheoGia(long giaToiDa) throws Exception {
        if (ds == null) getGoiVip();
        ArrayList<GoiVip> temp = new ArrayList<>();
        for (GoiVip g : ds) {
            if (g.getGia() <= giaToiDa) {
                temp.add(g);
            }
        }
        return temp;
    }
}