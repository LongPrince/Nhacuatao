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
import Model.GoiVip;
import Model.GoiVipBO;

/**
 * Servlet implementation class AdminGoiController
 */
@WebServlet("/AdminGoi")
public class AdminGoiController extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        // 1. Kiểm tra đăng nhập Admin
        HttpSession session = request.getSession();
        Admin ad = (Admin) session.getAttribute("admin");
        
        if (ad == null) {
            response.sendRedirect("AdminLoginController");
            return;
        }
        
        GoiVipBO gbo = new GoiVipBO();
        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        try {
            // XỬ LÝ XÓA
            if ("delete".equals(action) && idStr != null) {
                gbo.xoaGoi(Integer.parseInt(idStr));
                response.sendRedirect("AdminGoi");
                return;
            }

            // HIỂN THỊ DANH SÁCH
            ArrayList<GoiVip> dsGoi = gbo.getGoiVip();
            request.setAttribute("dsGoi", dsGoi);
            request.setAttribute("tongGoi", dsGoi.size());
            
            request.getRequestDispatcher("AdminGoi.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        GoiVipBO gbo = new GoiVipBO();
        
        try {
            String maStr = request.getParameter("txtMagoi");
            String tenGoi = request.getParameter("txtTengoi");
            int soNgay = Integer.parseInt(request.getParameter("txtSongay"));
            long gia = Long.parseLong(request.getParameter("txtGia"));

            if (maStr == null || maStr.isEmpty()) {
                // THÊM MỚI
                gbo.themGoi(tenGoi, soNgay, gia);
            } else {
                // CẬP NHẬT
                gbo.suaGoi(Integer.parseInt(maStr), tenGoi, soNgay, gia);
            }
            response.sendRedirect("AdminGoi");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}