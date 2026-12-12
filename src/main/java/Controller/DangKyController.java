package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import Model.khachhangbo;
import Util.hashpass;

@WebServlet("/DangKyController")
public class DangKyController extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("DangKy.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            String hoten = request.getParameter("txthoten");
            String sdt = request.getParameter("txtsdt");
            String email = request.getParameter("txtemail");
            String tendn = request.getParameter("txtun");
            String matkhau = request.getParameter("txtpass");

            khachhangbo khbo = new khachhangbo();

            // 1. Kiểm tra trùng tên đăng nhập
            if (khbo.getKhachHang(tendn) != null) {
                request.setAttribute("tb", "Tên đăng nhập đã tồn tại!");
                request.getRequestDispatcher("DangKy.jsp").forward(request, response);
                return;
            }

            // 2. MÃ HÓA MẬT KHẨU ĐỂ ĐỒNG BỘ VỚI BCRYPT
            String matkhauMahoa = hashpass.hasPasword(matkhau);

            // 3. Thêm mới khách hàng (Hàm này bạn thêm vào BO/DAO)
            // Lưu ý: mk trong DB của bạn đang là text thường, nhưng từ giờ sẽ lưu dạng hash
            int check = khbo.ThemKhachHang(hoten, sdt, email, tendn, matkhauMahoa);

            if (check > 0) {
                response.sendRedirect("DangNhapController");
            } else {
                request.setAttribute("tb", "Đăng ký không thành công!");
                request.getRequestDispatcher("DangKy.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}