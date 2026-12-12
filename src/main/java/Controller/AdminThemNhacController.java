package Controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import Model.loai;
import Model.loaibo;
import Model.nhacbo;

@WebServlet("/AdminThemNhac")
public class AdminThemNhacController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // ĐƯỜNG DẪN VẬT LÝ ĐẾN SOURCE CODE
    private final String PATH_SOURCE = "C:/Users/ASUS/Documents/Study/Web/Nhacuatao/src/main/webapp/";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            loaibo lbo = new loaibo();
            ArrayList<loai> dsLoai = lbo.getloai();
            request.setAttribute("dsLoai", dsLoai);
            request.getRequestDispatcher("AdminThemNhac.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!ServletFileUpload.isMultipartContent(request)) return;

        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        upload.setHeaderEncoding("UTF-8");
        
        String ten = "", nghesi = "", anh = "", music = "", demo = "";
        long maloai = 0; 
        int thoiluong = 0;

        try {
            List<FileItem> items = upload.parseRequest(request);
            
            // Bước 1: Duyệt lấy các trường văn bản
            for (FileItem item : items) {
                if (item.isFormField()) {
                    String name = item.getFieldName();
                    String value = item.getString("UTF-8");
                    if (name.equals("txtTen")) ten = value;
                    if (name.equals("txtNghesi")) nghesi = value;
                    if (name.equals("txtMaloai")) {
                        maloai = (value == null || value.isEmpty()) ? 0 : Long.parseLong(value);
                    }
                    if (name.equals("txtThoiluong")) {
                        thoiluong = (value == null || value.isEmpty()) ? 0 : Integer.parseInt(value);
                    }
                }
            }

            // Bước 2: Duyệt xử lý upload file song song (Deploy & Source)
            for (FileItem item : items) {
                if (!item.isFormField()) {
                    String fileName = new File(item.getName()).getName();
                    if (fileName != null && !fileName.isEmpty()) {
                        String folder = item.getFieldName().equals("fileAnh") ? "images1" : "music1";
                        
                        // --- 1. XỬ LÝ LƯU VÀO THƯ MỤC DEPLOY (SERVER) ---
                        String dirDeploy = getServletContext().getRealPath("/") + folder;
                        File folderDeploy = new File(dirDeploy);
                        if (!folderDeploy.exists()) folderDeploy.mkdirs();

                        File fileDeploy = new File(dirDeploy + File.separator + fileName);
                        // Xóa file cũ ở Deploy nếu có để tránh lỗi tranh chấp file
                        if (fileDeploy.exists()) fileDeploy.delete(); 
                        item.write(fileDeploy);

                        // --- 2. XỬ LÝ COPY VÀO THƯ MỤC SOURCE (LƯU VĨNH VIỄN) ---
                        String dirSource = PATH_SOURCE + folder;
                        File folderSource = new File(dirSource);
                        if (!folderSource.exists()) folderSource.mkdirs();

                        File fileSource = new File(dirSource + File.separator + fileName);
                        
                        // Sử dụng Java NIO Files để copy với option REPLACE_EXISTING (Ghi đè tuyệt đối)
                        try {
                            Files.copy(fileDeploy.toPath(), fileSource.toPath(), StandardCopyOption.REPLACE_EXISTING);
                        } catch (Exception e) {
                            System.err.println("Cảnh báo: Không thể copy vào Source (có thể do Eclipse đang khóa file): " + e.getMessage());
                        }
                        
                        // Lưu đường dẫn vào biến để nạp DB
                        String relativePath = folder + "/" + fileName;
                        if (item.getFieldName().equals("fileAnh")) anh = relativePath;
                        if (item.getFieldName().equals("fileMusic")) music = relativePath;
                        if (item.getFieldName().equals("fileDemo")) demo = relativePath;
                    }
                }
            }
            
            // Bước 3: Lưu vào DB
            nhacbo nbo = new nhacbo();
            nbo.themNhac(ten, maloai, anh, music, demo, nghesi, thoiluong);
            
            response.sendRedirect("AdminNhac");
            
        } catch (Exception e) { 
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi: " + e.getMessage());
        }
    }
}