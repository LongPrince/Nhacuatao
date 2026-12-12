package Controller;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DangXuatController")
public class DangXuatController extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.getSession().invalidate(); // Hủy toàn bộ session
        response.sendRedirect("HomeController");
    }
}