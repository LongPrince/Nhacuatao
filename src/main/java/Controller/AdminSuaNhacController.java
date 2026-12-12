package Controller;

import java.io.File;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FileUtils; // Cần thư viện commons-io

import Model.nhac;
import Model.nhacbo;
import Model.loaibo;

@WebServlet("/AdminSuaNhac")
public class AdminSuaNhacController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // ĐƯỜNG DẪN VẬT LÝ ĐẾN SOURCE CODE (Để không bị mất file khi deploy)
    private final String PATH_SOURCE = "C:/Users/ASUS/Documents/Study/Web/Nhacuatao/src/main/webapp/";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            long id = Long.parseLong(request.getParameter("id"));
            nhacbo nbo = new nhacbo();
            loaibo lbo = new loaibo();
            
            request.setAttribute("song", nbo.getByID(id));
            request.setAttribute("dsLoai", lbo.getloai());
            request.getRequestDispatcher("AdminSuaNhac.jsp").forward(request, response);
        } catch (Exception e) {
            response.sendRedirect("AdminNhac");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (request.getContentLength() <= 0) {
            response.sendRedirect("AdminNhac");
            return;
        }

        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        upload.setHeaderEncoding("UTF-8");

        long manhac = 0, maloai = 0;
        int thoiluong = 0;
        String tennhac = "", nghesi = "", anh = null, music = null, demo = null;

        try {
            List<FileItem> fileItems = upload.parseRequest(request);
            
            // Bước 1: Lấy các thông tin text trước
            for (FileItem fileItem : fileItems) {
                if (fileItem.isFormField()) {
                    String name = fileItem.getFieldName();
                    String value = fileItem.getString("UTF-8");
                    if (name.equals("txtManhac")) manhac = Long.parseLong(value);
                    if (name.equals("txtTen")) tennhac = value;
                    if (name.equals("txtNghesi")) nghesi = value;
                    if (name.equals("txtMaloai")) maloai = Long.parseLong(value);
                    if (name.equals("txtThoiluong")) thoiluong = Integer.parseInt(value);
                }
            }

            // Lấy thông tin bài hát hiện tại trong DB
            nhacbo nbo = new nhacbo();
            nhac oldSong = nbo.getByID(manhac);

            // Bước 2: Xử lý Up file trực tiếp
            for (FileItem fileItem : fileItems) {
                if (!fileItem.isFormField()) {
                    String fileName = fileItem.getName();
                    if (fileName != null && !fileName.equals("")) {
                        String folder = fileItem.getFieldName().equals("fileAnh") ? "images1" : "music1";
                        
                        // 1. Lưu vào thư mục Deploy (để xem được ngay)
                        String dirDeploy = request.getServletContext().getRealPath("") + File.separator + folder;
                        File fileDeploy = new File(dirDeploy + File.separator + fileName);
                        if (!new File(dirDeploy).exists()) new File(dirDeploy).mkdirs();
                        fileItem.write(fileDeploy);

                        // 2. Copy vào thư mục Source (để lưu vĩnh viễn)
                        String dirSource = PATH_SOURCE + folder;
                        File fileSource = new File(dirSource + File.separator + fileName);
                        if (!new File(dirSource).exists()) new File(dirSource).mkdirs();
                        FileUtils.copyFile(fileDeploy, fileSource);

                        // Gán đường dẫn lưu DB
                        if (fileItem.getFieldName().equals("fileAnh")) anh = folder + "/" + fileName;
                        if (fileItem.getFieldName().equals("fileMusic")) music = folder + "/" + fileName;
                        if (fileItem.getFieldName().equals("fileDemo")) demo = folder + "/" + fileName;
                    }
                }
            }

            // Bước 3: Giữ lại file cũ nếu không chọn file mới
            if (anh == null) anh = oldSong.getAnh();
            if (music == null) music = oldSong.getMusic();
            if (demo == null) demo = oldSong.getMusic_demo();

            // Bước 4: Cập nhật Database
            nbo.suaNhac(manhac, tennhac, maloai, anh, music, demo, nghesi, thoiluong);
            
            response.sendRedirect("AdminNhac");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminNhac?error=1");
        }
    }
}