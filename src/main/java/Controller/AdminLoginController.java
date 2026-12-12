package Controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.Admin;
import Model.AdminBO;

@WebServlet("/AdminLoginController")
public class AdminLoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AdminLoginController() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Nếu đã đăng nhập rồi mà cố vào trang login thì đá về trang HomeAdmin
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") != null) {
            response.sendRedirect("AdminHomeController");
            return;
        }
        
        // Chuyển hướng đến trang giao diện đăng nhập
        // Lưu ý đường dẫn: File jsp này mình sẽ để trong thư mục WebContent/Admin/
        RequestDispatcher rd = request.getRequestDispatcher("AdminLogin.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            
            String tenDn = request.getParameter("tendn");
            String matKhau = request.getParameter("matkhau");
            
            AdminBO bo = new AdminBO();
            Admin ad = bo.kTraDangNhap(tenDn, matKhau);
            
            if (ad != null) {
                // Đăng nhập thành công!
                
                // 1. Tạo session lưu thông tin admin
                HttpSession session = request.getSession();
                session.setAttribute("admin", ad);
                
                // 2. Chuyển hướng vào trang quản trị (Dashboard)
                response.sendRedirect("AdminHomeController");
            } else {
                // Đăng nhập thất bại
                request.setAttribute("thongbao", "Sai tên đăng nhập hoặc mật khẩu!");
                request.setAttribute("user_input", tenDn); // Giữ lại tên đăng nhập để đỡ phải gõ lại
                
                // Quay lại trang login
                RequestDispatcher rd = request.getRequestDispatcher("AdminLogin.jsp");
                rd.forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}