package Controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.Admin;
import Model.nhac;
import Model.nhacbo;

@WebServlet("/AdminNhac")
public class AdminNhacController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Thiết lập tiếng Việt
            request.setCharacterEncoding("utf-8");
            response.setCharacterEncoding("utf-8");

            nhacbo nbo = new nhacbo();
            // 1. Kiểm tra đăng nhập Admin
            HttpSession session = request.getSession();
            Admin ad = (Admin) session.getAttribute("admin");
            
            if (ad == null) {
                response.sendRedirect("AdminLoginController");
                return;
            }
            
            // 1. Gọi SQL Procedure lấy Map thống kê (Nhạc, Nghệ sĩ, Thể loại)
            Map<String, Integer> stats = nbo.getThongKeTongQuan();
            
            // 2. Lấy danh sách nhạc để hiển thị bảng
            ArrayList<nhac> dsNhac = nbo.getnhac();
         // --- ĐOẠN CODE FIX LỖI XÓA NẰM Ở ĐÂY ---
            String action = request.getParameter("action");
            String idXoa = request.getParameter("id");
            
            if (action != null && action.equals("delete") && idXoa != null) {
                long manhac = Long.parseLong(idXoa);
                nbo.xoaNhac(manhac); // Gọi hàm xóa từ tầng bo/dao
                // Sau khi xóa xong, redirect lại chính nó để làm mới danh sách (tránh F5 bị xóa tiếp)
                response.sendRedirect("AdminNhac");
                return; 
            }
            // ---------------------------------------
            // 3. Đẩy dữ liệu sang JSP
            // Gửi từng giá trị từ Map để dễ gọi ở JSP bằng ${...}
            request.setAttribute("tongSoNhac", stats.get("tongSoNhac"));
            request.setAttribute("tongSoNgheSi", stats.get("tongSoNgheSi"));
            request.setAttribute("tongSoTheLoai", stats.get("tongSoTheLoai"));
            
            request.setAttribute("dsNhac", dsNhac);

            // Forward tới trang giao diện
            request.getRequestDispatcher("AdminNhac.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("AdminNhac.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}