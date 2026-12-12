package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.GoiVip;
import Model.GoiVipBO;
import Model.khachhang;     
import Model.khachhangdao; 

@WebServlet("/PremiumController")
public class PremiumController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // 1. Lấy danh sách gói VIP để hiển thị
            GoiVipBO bo = new GoiVipBO();
            ArrayList<GoiVip> list = bo.getGoiVip();
            request.setAttribute("dsgoi", list);

            // 2. Lấy thông tin khách hàng từ session
            HttpSession session = request.getSession();
            khachhang kh = (khachhang) session.getAttribute("kh");
            
            int currentMagoi = 0; 
            boolean isPending = false; // Biến kiểm tra có đơn chờ duyệt hay không
            
            if (kh != null) {
                khachhangdao khDao = new khachhangdao(); 
                
                // A. Lấy mã gói VIP hiện tại (Đã được Admin duyệt)
                currentMagoi = khDao.getGoiVipDangDung(kh.getMakh());
                
                // B. [BỔ SUNG] Kiểm tra xem khách có hóa đơn nào đang trạng thái 0 (Chờ duyệt) không
                isPending = khDao.hasPendingInvoice(kh.getMakh());
            }

            // 3. Gửi dữ liệu sang JSP
            request.setAttribute("currentMagoi", currentMagoi);
            request.setAttribute("isPending", isPending); // Gửi cờ kiểm tra chờ duyệt
            
            // Xử lý thông báo từ Redirect (nếu có)
            String status = request.getParameter("status");
            if("success_pending".equals(status)) {
                request.setAttribute("msg", "Đăng ký thành công! Vui lòng chờ Admin duyệt hóa đơn.");
            } else if("already_pending".equals(request.getParameter("error"))) {
                request.setAttribute("msgError", "Bạn đang có một yêu cầu chờ duyệt. Vui lòng không thực hiện lại.");
            }

            request.getRequestDispatcher("Premium.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi: " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}