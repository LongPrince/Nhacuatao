package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import Model.loai;
import Model.loaibo;
import Model.nhac;
import Model.nhacbo;

@WebServlet("/HomeController")
public class HomeController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // 1. Cấu hình Tiếng Việt cho Request/Response
            request.setCharacterEncoding("utf-8");
            response.setCharacterEncoding("utf-8");

            // 2. Khởi tạo các BO để lấy dữ liệu
            loaibo lbo = new loaibo();
            nhacbo nbo = new nhacbo();

            // 3. LẤY DANH SÁCH THỂ LOẠI (để hiện thanh menu ngang)
            // JSP dùng biến: ${dsloai}
            ArrayList<loai> dsloai = lbo.getloai();
            request.setAttribute("dsloai", dsloai);

            // 4. LẤY DANH SÁCH NHẠC (để hiện list nhạc bên dưới)
            ArrayList<nhac> dsAllNhac = nbo.getnhac(); // Lấy tất cả trước
            ArrayList<nhac> dsHienThi = new ArrayList<nhac>(); // List này để chứa kết quả sau khi lọc

            // --- XỬ LÝ LỌC VÀ TÌM KIẾM ---
            String ml = request.getParameter("ml");             // Lấy mã loại từ URL (khi bấm menu)
            String txtsearch = request.getParameter("txtsearch"); // Lấy từ khóa tìm kiếm

            if (txtsearch != null && !txtsearch.isEmpty()) {
                // TRƯỜNG HỢP 1: TÌM KIẾM
                // JSP input name="txtsearch"
                for (nhac n : dsAllNhac) {
                    // Tìm theo tên nhạc hoặc ca sĩ (không phân biệt hoa thường)
                    if (n.getTennhac().toLowerCase().contains(txtsearch.toLowerCase()) || 
                        n.getNghesi().toLowerCase().contains(txtsearch.toLowerCase())) {
                        dsHienThi.add(n);
                    }
                }
            } else if (ml != null && !ml.isEmpty()) {
                // TRƯỜNG HỢP 2: LỌC THEO THỂ LOẠI
                // JSP link: href="HomeController?ml=${l.maloai}"
                // Lưu ý: Nếu trong model Nhac, maloai là int thì phải ép kiểu
                int maLoaiInt = Integer.parseInt(ml); 
                for (nhac n : dsAllNhac) {
                    if (n.getMaloai() == maLoaiInt) {
                        dsHienThi.add(n);
                    }
                }
            } else {
                // TRƯỜNG HỢP 3: KHÔNG LÀM GÌ -> HIỆN TẤT CẢ
                dsHienThi = dsAllNhac;
            }

            // Đẩy danh sách nhạc cuối cùng sang JSP
            // JSP dùng biến: ${dsnhac}
            request.setAttribute("dsnhac", dsHienThi);

            // 5. Chuyển tiếp sang trang giao diện
            request.getRequestDispatcher("Home.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}