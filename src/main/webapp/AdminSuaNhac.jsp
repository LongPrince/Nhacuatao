<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Chỉnh sửa bài hát- Admin </title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --primary: #ff5500; }
        body { background: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .edit-card { 
            background: white; border-radius: 15px; padding: 30px; 
            box-shadow: 0 10px 25px rgba(0,0,0,0.05); margin-top: 20px;
        }
        .form-control { border-radius: 8px; }
        .btn-update { background: var(--primary); color: white; border-radius: 8px; font-weight: bold; border: none; }
        .preview-img { width: 120px; height: 120px; object-fit: cover; border-radius: 10px; border: 2px solid #eee; }
        .badge-old { background: #e9ecef; color: #666; font-size: 0.8rem; }
    </style>
</head>
<body>
    <div class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-md-10 edit-card">
                <div class="d-flex align-items-center mb-4">
                    <a href="AdminNhac" class="btn btn-outline-secondary btn-sm mr-3"><i class="fa fa-arrow-left"></i></a>
                    <h3 class="m-0 font-weight-bold">Chỉnh sửa bài hát</h3>
                </div>

                <form action="AdminSuaNhac" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="txtManhac" value="${song.manhac}">
                    
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold">Tên bài hát</label>
                            <input type="text" name="txtTen" class="form-control" value="${song.tennhac}" required>
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold">Nghệ sĩ</label>
                            <input type="text" name="txtNghesi" class="form-control" value="${song.nghesi}" required>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold">Thể loại</label>
                            <select name="txtMaloai" class="form-control">
                                <c:forEach items="${dsLoai}" var="l">
                                    <option value="${l.maloai}" ${l.maloai == song.maloai ? 'selected' : ''}>
                                        ${l.tenloai}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold">Thời lượng (giây)</label>
                            <input type="number" name="txtThoiluong" class="form-control" value="${song.thoi_luong}">
                        </div>
                    </div>

                    <div class="form-group border p-3 rounded bg-light">
                        <label class="font-weight-bold">Ảnh bìa</label>
                        <div class="d-flex align-items-center">
                            <img id="imgPreview" src="${song.anh}" class="preview-img mr-3 shadow-sm">
                            <div class="flex-grow-1">
                                <input type="file" name="fileAnh" id="fileAnh" class="form-control-file mb-2" accept="image/*">
                                <div class="badge-old p-2 rounded">
                                    <i class="fa fa-link"></i> Hiện tại: ${song.anh}
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold">File nhạc Full (.mp3)</label>
                            <input type="file" name="fileMusic" class="form-control-file border p-2 w-100 bg-white" accept=".mp3">
                            <small class="text-muted">Hiện tại: ${song.music}</small>
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold">File nhạc Demo (.mp3)</label>
                            <input type="file" name="fileDemo" class="form-control-file border p-2 w-100 bg-white" accept=".mp3">
                            <small class="text-muted">Hiện tại: ${song.music_demo}</small>
                        </div>
                    </div>

                    <div class="text-right mt-4 pt-3 border-top">
                        <a href="AdminNhac" class="btn btn-secondary px-4 mr-2">Hủy</a>
                        <button type="submit" class="btn btn-update px-5 shadow">Lưu bài hát</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        // Xử lý xem trước ảnh khi chọn file mới
        document.getElementById('fileAnh').onchange = function (evt) {
            const [file] = this.files;
            if (file) {
                document.getElementById('imgPreview').src = URL.createObjectURL(file);
            }
        };
    </script>
</body>
</html>