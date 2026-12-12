package Controller;

import java.io.IOException;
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

@WebServlet("/ThanhToanController")
public class ThanhToanController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ThanhToanController() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // 1. Kiểm tra đăng nhập
            HttpSession session = request.getSession();
            khachhang kh = (khachhang) session.getAttribute("kh");

            if (kh == null) {
                response.sendRedirect("DangNhapController");
                return;
            }

            // 2. Lấy magoi từ URL (ví dụ: ThanhToanController?magoi=1)
            String magoiStr = request.getParameter("magoi");
            
            if (magoiStr != null) {
                int magoi = Integer.parseInt(magoiStr);
                
                // 3. Lấy thông tin gói VIP để hiển thị lên hóa đơn
                GoiVipBO bo = new GoiVipBO();
                GoiVip goi = bo.timTheoMa(magoi); // Hàm này bạn đã viết ở các bước trước

                if (goi != null) {
                	// TẠO NỘI DUNG CHUYỂN KHOẢN DUY NHẤT
                    // Cấu trúc: VIP + Mã KH + Mã Gói + Thời gian (mili giây)
                    String description = "VIP" + kh.getMakh() + "G" + goi.getMagoi() + "T" + (System.currentTimeMillis() % 100000);
                    
                    request.setAttribute("g", goi);
                    request.setAttribute("description", description);
                    request.setAttribute("g", goi);
                    request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
                } else {
                    response.sendRedirect("PremiumController"); // Gói không tồn tại
                }
            } else {
                response.sendRedirect("PremiumController");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println(e.getMessage());
        }
    }

    // Xử lý khi bấm nút "Xác nhận thanh toán"
 // Trong file Controller/ThanhToanController.java (Phần doPost)

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            khachhang kh = (khachhang) session.getAttribute("kh");
            if (kh == null) { response.sendRedirect("DangNhapController"); return; }

            int magoi = Integer.parseInt(request.getParameter("magoi"));
            String description = request.getParameter("description"); // LẤY MÃ TỪ JSP GỬI LÊN
            
            GoiVipBO bo = new GoiVipBO();
            GoiVip goi = bo.timTheoMa(magoi);
            
            khachhangdao dao = new khachhangdao();
            
            if (dao.hasPendingInvoice(kh.getMakh())) {
                response.sendRedirect("PremiumController?error=already_pending");
                return;
            }

            if (goi != null) {
                // Cập nhật hàm muaGoiVip để lưu mã nội dung chuyển khoản
                dao.muaGoiVip(kh.getMakh(), magoi, (long)goi.getGia(), description);
                
                // Chuyển hướng lại chính trang ThanhToan nhưng ở trạng thái "Đang chờ"
                response.sendRedirect("ThanhToanController?magoi=" + magoi + "&isWaiting=true&description=" + description);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Loi: " + e.getMessage());
        }   }
    }