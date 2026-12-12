package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession; // Đừng quên import cái này

import Model.khachhang;
import Model.nhac;
import Model.nhacdao;

@WebServlet("/PlayController")
public class PlayController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try { 
            // 1. Nhận tham số từ URL và gửi request theo từng trường
            String ma_raw = request.getParameter("manhac");
            String ml_raw = request.getParameter("ml"); // Mã loại (nếu có để lọc playlist)

            long manhac = 0;
            if (ma_raw != null && !ma_raw.isEmpty()) {
                manhac = Long.parseLong(ma_raw);
            }

            nhacdao dao = new nhacdao();
            ArrayList<nhac> list;

            // 2. Xử lý Playlist để tính Next/Back 
            // Nếu có mã loại -> Lấy list theo loại. Nếu không -> Lấy tất cả.
            if (ml_raw != null && !ml_raw.isEmpty()) {
                long maloai = Long.parseLong(ml_raw);
                list = dao.getNhacByLoai(maloai);
                request.setAttribute("activeMaloai", maloai); // Gửi lại để JSP giữ context
            } else {
                list = dao.getnhac();
            }

            // Nếu chưa chọn bài nào, mặc định lấy bài đầu tiên của list
            if (manhac == 0 && !list.isEmpty()) {
                manhac = list.get(0).getManhac();
            }

            // 3. Tính toán ID bài Next và Back
            long nextId = -1;
            long backId = -1;
            
            for (int i = 0; i < list.size(); i++) {
                if (list.get(i).getManhac() == manhac) {
                    // Logic vòng tròn: Hết bài cuối về bài đầu
                    if (i == 0) backId = list.get(list.size() - 1).getManhac();
                    else backId = list.get(i - 1).getManhac();
                    
                    if (i == list.size() - 1) nextId = list.get(0).getManhac();
                    else nextId = list.get(i + 1).getManhac();
                    
                    break;
                }
            }

            // 4. Lấy chi tiết bài hát hiện tại (Logic MỚI: Check VIP từ SQL)
            
            // Lấy User từ Session
            HttpSession session = request.getSession();
            khachhang kh = (khachhang) session.getAttribute("kh");
            Long makh = (kh != null) ? kh.getMakh() : null;

            // Gọi hàm DAO mới (Sử dụng Stored Procedure)
            // Hàm này sẽ tự trả về link Full hoặc Demo tùy vào makh
            nhac currentSong = dao.getNhacChoPlayer(manhac, makh);

            // 5. Kiểm tra xem có phải đang nghe Demo không 
            // (Để hiện nút "Mua VIP" bên giao diện)
            boolean isDemo = false;
            if (currentSong != null && currentSong.getMusic() != null) {
                // Kiểm tra thủ công: Nếu link chứa chữ "demo"
                if (currentSong.getMusic().toLowerCase().contains("demo")) {
                    isDemo = true;
                }
            }

            // 6. Đẩy dữ liệu ra JSP
            request.setAttribute("n", currentSong);      // Bài hát hiện tại (đã xử lý link)
            request.setAttribute("nextId", nextId);      // ID bài sau
            request.setAttribute("backId", backId);      // ID bài trước
            request.setAttribute("isDemo", isDemo);      // Cờ báo hiệu Demo

            request.getRequestDispatcher("Player.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            // Có thể chuyển hướng về trang lỗi hoặc Home nếu có lỗi
        }
    }
}