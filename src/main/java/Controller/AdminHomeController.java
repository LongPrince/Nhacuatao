package Controller;

import java.io.IOException;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.Admin;
import Model.HoaDonBO;
import Model.chitiethddao;

@WebServlet("/AdminHomeController")
public class AdminHomeController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Admin ad = (Admin) session.getAttribute("admin");
        
        if (ad == null) {
            response.sendRedirect("AdminLoginController");
            return;
        }

        try {
            // 1. Lấy dữ liệu biểu đồ từ chitiethddao
            chitiethddao ctDao = new chitiethddao();
            Map<String, Integer> thongKeVIP = ctDao.getDataBieuDoGoiVip();
            request.setAttribute("thongKeVIP", thongKeVIP);
            
            // 2. Lấy dữ liệu 3 ô tiền từ HoaDonBO
            HoaDonBO hdBo = new HoaDonBO();
            long dtNgay = hdBo.getDoanhThuTheoLoai("ngay");
            long dtThang = hdBo.getDoanhThuTheoLoai("thang");
            long dtNam = hdBo.getDoanhThuTheoLoai("nam");

            request.setAttribute("dtNgay", dtNgay);
            request.setAttribute("dtThang", dtThang);
            request.setAttribute("dtNam", dtNam);
            
        } catch (Exception e) {
            e.printStackTrace();
            // Gán giá trị mặc định là 0 nếu có lỗi SQL để tránh NullPointerException trên JSP
            request.setAttribute("dtNgay", 0L);
            request.setAttribute("dtThang", 0L);
            request.setAttribute("dtNam", 0L);
        }

        request.getRequestDispatcher("AdminHome.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}