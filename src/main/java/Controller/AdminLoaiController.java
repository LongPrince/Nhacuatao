package Controller;

import java.io.IOException;
import java.util.ArrayList; // Cần thêm import này

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.Admin;
import Model.loai;    // Cần thêm import này
import Model.loaibo;  // Cần thêm import này

@WebServlet("/AdminLoai")
public class AdminLoaiController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        
        loaibo lbo = new loaibo();
        String action = request.getParameter("action");
        String idStr = request.getParameter("id");
        // 1. Kiểm tra đăng nhập Admin
        HttpSession session = request.getSession();
        Admin ad = (Admin) session.getAttribute("admin");
        
        if (ad == null) {
            response.sendRedirect("AdminLoginController");
            return;
        }

        try {
            // 1. Xử lý Xóa
            if ("delete".equals(action) && idStr != null) {
                lbo.xoaLoai(Long.parseLong(idStr));
                response.sendRedirect("AdminLoai");
                return;
            }

            // 2. Hiển thị danh sách
            ArrayList<loai> dsLoai = lbo.getloai();
            request.setAttribute("dsLoai", dsLoai);
            request.setAttribute("tongLoai", dsLoai.size());
            
            request.getRequestDispatcher("AdminLoai.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminLoai"); // Nếu lỗi thì quay lại trang danh sách
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        loaibo lbo = new loaibo();
        
        String maStr = request.getParameter("txtMaloai"); // ID để biết là Sửa hay Thêm
        String tenLoai = request.getParameter("txtTenloai");

        try {
            if (maStr == null || maStr.trim().isEmpty()) {
                // Thêm mới nếu không có mã loại (Dùng cho Form Thêm)
                lbo.themLoai(tenLoai);
            } else {
                // Cập nhật nếu có mã loại (Dùng cho Form Sửa)
                lbo.suaLoai(Long.parseLong(maStr), tenLoai);
            }
            response.sendRedirect("AdminLoai");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminLoai");
        }
    }
}