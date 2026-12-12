package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.HoaDonDAO;
import Model.khachhangdao;



@WebServlet("/CheckStatus")
public class CheckStatusController extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String maGD = request.getParameter("maGD");
        boolean updated = false;
        try {
            khachhangdao dao = new khachhangdao();
            // Kiểm tra xem đơn hàng với nội dung maGD này 
            // đã có ma_giao_dich THẬT (khác với mã tạm) chưa
            updated = dao.isPaymentReceived(maGD); 
        } catch (Exception e) { e.printStackTrace(); }

        response.setContentType("application/json");
        response.getWriter().write("{\"isUpdatedFromBank\": " + updated + "}");
    }
}