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
import Model.khachhang;
import Model.khachhangbo;

/**
 * Servlet implementation class AdminUserController
 */

@WebServlet("/AdminUser")
public class AdminUserController extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Kiểm tra đăng nhập Admin
        HttpSession session = request.getSession();
        Admin ad = (Admin) session.getAttribute("admin");
        
        if (ad == null) {
            response.sendRedirect("AdminLoginController");
            return;
        }

        khachhangbo khbo = new khachhangbo();
        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        try {
            // 2. Xử lý xóa khách hàng
            if ("delete".equals(action) && idStr != null) {
                khbo.xoa(Long.parseLong(idStr));
                response.sendRedirect("AdminUser");
                return;
            }

            // 3. Lấy danh sách và thống kê
            ArrayList<khachhang> ds = khbo.getall();
            request.setAttribute("dsUser", ds);
            request.setAttribute("tongUser", ds.size()); // Thống kê số lượng

            request.getRequestDispatcher("AdminUser.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}