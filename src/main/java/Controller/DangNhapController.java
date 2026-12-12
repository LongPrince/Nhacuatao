package Controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import Model.khachhang;
import Model.khachhangbo;
import Util.hashpass;

@WebServlet("/DangNhapController")
public class DangNhapController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            String un = request.getParameter("txtun");
            String pas = request.getParameter("txtpass");
            String captchaInput = request.getParameter("txtcaptcha");
            
            HttpSession session = request.getSession();

            // 1. Lấy số lần đăng nhập sai từ session
            Integer failCount = (Integer) session.getAttribute("loginFailCount");
            if (failCount == null) failCount = 0;
            System.out.println("Lan dang nhap sai hien tai: " + failCount); // Log kiểm tra

            // 2. Kiểm tra Captcha NẾU đã sai quá 3 lần
            if (failCount >= 3) {
                String captchaGen = (String) session.getAttribute("captcha_key");
                
                // Nếu người dùng chưa nhập captcha hoặc nhập sai
                if (captchaInput == null || captchaGen == null || !captchaGen.equalsIgnoreCase(captchaInput)) {
                    request.setAttribute("tb", "Mã xác nhận không đúng!");
                    request.setAttribute("showCaptcha", true); // Báo cho JSP hiện captcha
                    request.setAttribute("txtun", un); // Giữ lại tên đăng nhập
                    request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
                    return; // Dừng ngay, không kiểm tra pass nữa
                }
            }

            // 3. Kiểm tra Tài khoản & Mật khẩu
            khachhangbo khbo = new khachhangbo();
            khachhang kh = khbo.getKhachHang(un);
            
            // Log để debug xem lấy được khách hàng không
            if(kh == null) {
                System.out.println("Khach hang khong ton tai trong DB");
            } else {
                System.out.println("Tim thay KH: " + kh.getTendn());
                System.out.println("Pass nhap: " + pas + " - Pass DB: " + kh.getMatkhau());
            }

            // Kiểm tra mật khẩu (Lưu ý: Nếu DB đang lưu pass thường mà dùng hashpass check sẽ sai)
            // Nếu bạn chưa mã hóa pass trong DB, hãy đổi thành: if (kh != null && pas.equals(kh.getMatkhau()))
            if (kh != null && hashpass.checkPassword(pas, kh.getMatkhau())) {
                
                // --- ĐĂNG NHẬP THÀNH CÔNG ---
                System.out.println("Dang nhap THANH CONG! Chuyen huong Home...");
                session.setAttribute("kh", kh);
                session.setAttribute("loginFailCount", 0); // Reset số lần sai
                session.removeAttribute("captcha_key");
                
                response.sendRedirect("HomeController"); 
                return; // Quan trọng: return để code không chạy xuống dưới
            } else {
                
                // --- ĐĂNG NHẬP THẤT BẠI ---
                System.out.println("Dang nhap THAT BAI (Sai pass hoac user)");
                failCount++;
                session.setAttribute("loginFailCount", failCount);

                request.setAttribute("tb", "Tên đăng nhập hoặc mật khẩu sai!");
                request.setAttribute("txtun", un);
                
                // Nếu sai >= 3 lần thì bật cờ showCaptcha
                if (failCount >= 3) {
                    request.setAttribute("showCaptcha", true);
                }

                request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}