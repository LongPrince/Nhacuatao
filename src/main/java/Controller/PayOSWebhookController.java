package Controller;

import java.io.BufferedReader;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import Model.khachhangdao;

@WebServlet("/payos-webhook")
public class PayOSWebhookController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Fix: Ham doGet phai nam TRONG class de kiem tra link Ngrok
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain; charset=UTF-8");
        response.getWriter().write("Ngrok + Webhook đang hoạt động tốt! Hãy dùng phương thức POST để gửi dữ liệu.");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            // 1. Đọc nội dung JSON từ Request Body
            BufferedReader reader = request.getReader();
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }

            // 2. Sử dụng Gson để phân tích cú pháp JSON
            JsonObject json = JsonParser.parseString(sb.toString()).getAsJsonObject();
            
            // PayOS gửi dữ liệu nằm trong object "data"
            if (json.has("data")) {
                JsonObject data = json.getAsJsonObject("data");

                String description = data.get("description").getAsString(); // Nội dung CK (VIP...)
                String bankTrxId = data.get("reference").getAsString();     // Mã GD ngân hàng
                
                // 3. Cập nhật vào SQL
                khachhangdao dao = new khachhangdao();
                // Truyen dung 2 tham so nhu ham updateBankData da viet trong DAO
                dao.updateBankData(bankTrxId, description);

                System.out.println("Auto-Banking: Success! BankID: " + bankTrxId + " for Order: " + description);
            }

            // 4. Phản hồi cho PayOS (Bắt buộc 200)
            response.setStatus(200);
            response.getWriter().write("{\"status\": \"success\"}");

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(500);
        }
    }
}