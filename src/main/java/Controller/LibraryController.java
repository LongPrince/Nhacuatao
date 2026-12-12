package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.nhac;
import Model.nhacdao;
import Model.khachhang;

@WebServlet("/LibraryController")
public class LibraryController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // 1. Kiểm tra đăng nhập (Library thường yêu cầu đăng nhập mới xem được)
            // Nếu bạn muốn ai cũng xem được thì bỏ đoạn check login này đi
            HttpSession session = request.getSession();
            khachhang kh = (khachhang) session.getAttribute("kh");
            
            if (kh == null) {
                response.sendRedirect("DangNhapController");
                return;
            }

            // 2. Lấy danh sách tất cả bài hát
            nhacdao dao = new nhacdao();
            ArrayList<nhac> ds = dao.getnhac();

            // 3. Đẩy dữ liệu ra JSP
            request.setAttribute("dsnhac", ds);
            
            // 4. Chuyển hướng
            request.getRequestDispatcher("Library.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}