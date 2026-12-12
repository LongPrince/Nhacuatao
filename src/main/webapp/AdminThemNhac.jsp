<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
 <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Thêm bài hát mới - Admin </title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { background: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .add-card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 15px 35px rgba(0,0,0,0.1); margin: 30px auto; }
        .btn-add { background: #28a745; color: white; border-radius: 10px; font-weight: bold; transition: 0.3s; }
        .btn-add:hover { background: #218838; transform: translateY(-2px); }
        .preview-img { width: 150px; height: 150px; object-fit: cover; border-radius: 15px; background: #f8f9fa; border: 2px dashed #ddd; }
        .form-control { border-radius: 8px; }
        label { font-weight: 600; color: #444; }
    </style>
</head>
<body>
    <div class="container">
        <div class="add-card col-lg-10">
            <h3 class="font-weight-bold mb-4 text-success">
                <i class="fa fa-plus-circle mr-2"></i>Thêm bài hát mới
            </h3>
            
            <form action="AdminThemNhac" method="post" enctype="multipart/form-data">
                <div class="row">
                    <div class="col-md-8">
                        <div class="form-group">
                            <label><i class="fa fa-music mr-2"></i>Tên bài hát</label>
                            <input type="text" name="txtTen" class="form-control" placeholder="Nhập tên bài hát..." required>
                        </div>
                        
                        <div class="form-group">
                            <label><i class="fa fa-user mr-2"></i>Nghệ sĩ</label>
                            <input type="text" name="txtNghesi" class="form-control" placeholder="Tên ca sĩ, ban nhạc..." required>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6 form-group">
                                <label><i class="fa fa-tag mr-2"></i>Thể loại nhạc</label>
                                <select name="txtMaloai" class="form-control" required>
                                    <option value="">-- Chọn thể loại --</option>
                                    <c:forEach items="${dsLoai}" var="l">
                                        <option value="${l.maloai}">${l.tenloai}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label><i class="fa fa-clock mr-2"></i>Thời lượng (giây)</label>
                                <input type="number" name="txtThoiluong" class="form-control" placeholder="Ví dụ: 180">
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-4 text-center">
                        <label><i class="fa fa-image mr-2"></i>Ảnh bìa</label><br>
                        <img id="imgPreview" class="preview-img mb-3" src="https://via.placeholder.com/150">
                        <div class="custom-file">
                            <input type="file" name="fileAnh" id="fileAnh" class="form-control-file border p-1" accept="image/*" required>
                        </div>
                        <small class="text-muted">Định dạng: JPG, PNG, WebP</small>
                    </div>
                </div>
                
                <hr class="my-4">
                
                <div class="row">
                    <div class="col-md-6 form-group">
                        <label><i class="fa fa-file-audio mr-2"></i>File nhạc Full (.mp3)</label>
                        <input type="file" name="fileMusic" class="form-control-file border p-2 w-100" accept=".mp3" required>
                    </div>
                    <div class="col-md-6 form-group">
                        <label><i class="fa fa-headphones mr-2"></i>File nhạc Demo (.mp3)</label>
                        <input type="file" name="fileDemo" class="form-control-file border p-2 w-100" accept=".mp3">
                    </div>
                </div>
                
                <div class="mt-4 text-right">
                    <a href="AdminNhac" class="btn btn-light px-4 border mr-2">Hủy bỏ</a>
                    <button type="submit" class="btn btn-add px-5 shadow-sm">
                        <i class="fa fa-save mr-2"></i>Tạo bài hát mới
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Script xem trước ảnh khi chọn file
        document.getElementById('fileAnh').onchange = function (evt) {
            var reader = new FileReader();
            reader.onload = function (e) { 
                document.getElementById('imgPreview').src = e.target.result; 
            };
            if(this.files[0]) {
                reader.readAsDataURL(this.files[0]);
            }
        };
    </script>
</body>
</html>