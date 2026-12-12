package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.Admin;
import Model.HoaDon;
import Model.HoaDonBO;

@WebServlet("/AdminHoaDonController")
public class AdminHoaDonController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	
            // 1. Cấu hình tiếng Việt
            request.setCharacterEncoding("UTF-8");
            response.setCharacterEncoding("UTF-8");

            // 2. Kiểm tra quyền Admin
            HttpSession session = request.getSession();
            Admin ad = (Admin) session.getAttribute("admin");
            
            if (ad == null) {
                response.sendRedirect("AdminLoginController"); 
                return;
            }
            
            HoaDonBO bo = new HoaDonBO();

            // 3. Xử lý các hành động Duyệt hoặc Hủy
            String action = request.getParameter("action");
            String mahdStr = request.getParameter("mahd");

            if (action != null && mahdStr != null) {
                long mahd = Long.parseLong(mahdStr);

                if (action.equals("duyet")) {
                    String makhStr = request.getParameter("makh");
                    if (makhStr != null) {
                        long makh = Long.parseLong(makhStr);
                        // Gọi hàm xử lý Transaction: Cập nhật hóa đơn + Cộng ngày VIP
                        bo.xuLyDuyetDon(mahd, makh);
                        request.setAttribute("msg", "Đã duyệt và kích hoạt VIP cho hóa đơn #" + mahd);
                    }
                } 
                else if (action.equals("huy")) {
                    bo.xuLyHuyDon(mahd);
                    request.setAttribute("msg", "Đã hủy và xóa hóa đơn #" + mahd);
                }
            }

            // 4. Lấy dữ liệu mới nhất để hiển thị
            ArrayList<HoaDon> list = bo.getLichSuGiaoDich();
            long tongDoanhThu = bo.getTongDoanhThu();

            // 5. Đẩy dữ liệu sang JSP
            request.setAttribute("dsHoaDon", list); 
            request.setAttribute("tongDoanhThu", tongDoanhThu);
            request.getRequestDispatcher("AdminHoaDon.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi hệ thống: " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}