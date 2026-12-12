<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Quản Lý Kho Nhạc - Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* Layout & General */
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; overflow-x: hidden; }
        .main-content { margin-left: 260px; padding: 40px; transition: all 0.3s; }

        /* Ô thống kê nổi khối mini */
        .stat-card-mini { 
            background: #ffffff; border-radius: 16px; padding: 20px; border: none;
            box-shadow: 0 10px 25px rgba(0,0,0,0.04); 
            transition: all 0.3s ease; position: relative;
            border-bottom: 4px solid #ff5500;
        }
        .stat-card-mini:hover { transform: translateY(-5px); box-shadow: 0 15px 30px rgba(0,0,0,0.08); }
        .stat-title { font-size: 0.75rem; text-transform: uppercase; color: #888; font-weight: 700; letter-spacing: 1px; }
        .stat-value { font-size: 1.8rem; font-weight: 800; color: #2d3436; }

        /* Card & Table */
        .music-card { background: #fff; border-radius: 16px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.05); overflow: hidden; }
        .table thead th { 
            background-color: #f8f9fa; border: none; color: #636e72; 
            font-size: 0.8rem; text-transform: uppercase; padding: 15px; 
        }
        .table td { vertical-align: middle !important; border-top: 1px solid #f1f2f6; padding: 15px; }
        
        /* Album Art */
        .img-cover { width: 50px; height: 50px; border-radius: 10px; object-fit: cover; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        
        /* Badge & Buttons */
        .badge-cate { background: #f1f2f6; color: #2d3436; border-radius: 6px; padding: 6px 12px; font-weight: 600; font-size: 0.8rem; }
        .btn-action { width: 35px; height: 35px; border-radius: 8px; display: inline-flex; align-items: center; justify-content: center; transition: 0.2s; border: none; }
        .btn-edit { background: #e3f2fd; color: #1976d2; }
        .btn-edit:hover { background: #1976d2; color: #fff; }
        .btn-delete { background: #ffebee; color: #d32f2f; }
        .btn-delete:hover { background: #d32f2f; color: #fff; }
        
        .add-btn { background: #ff5500; color: white; border: none; border-radius: 12px; padding: 12px 25px; font-weight: 700; transition: 0.3s; }
        .add-btn:hover { background: #e64d00; box-shadow: 0 8px 20px rgba(255,85,0,0.3); color: white; }
    </style>
</head>
<body>

    <jsp:include page="Sidebar.jsp">
        <jsp:param name="active" value="nhac"/>
    </jsp:include>

    <main class="main-content">
        <div class="container-fluid">
            
            <div class="d-flex justify-content-between align-items-end mb-4">
                <div>
                    <h2 class="font-weight-bold mb-1">Quản lý Kho Nhạc</h2>
                    <p class="text-muted mb-0">Hệ thống đang lưu trữ <strong>${tongSoNhac}</strong> bản ghi âm.</p>
                </div>
                <a href="AdminThemNhac" class="btn add-btn">
                    <i class="fa-solid fa-plus mr-2"></i> Thêm bài hát mới
                </a>
            </div>

            <div class="row mb-5">
                <div class="col-md-4">
                    <div class="stat-card-mini">
                        <div class="stat-title">Tổng số bài hát</div>
                        <div class="stat-value">${tongSoNhac}</div>
                        <i class="fa-solid fa-music" style="position:absolute; right:20px; top:20px; color:#f8f9fa; font-size:2.5rem; z-index:0;"></i>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card-mini" style="border-bottom-color: #28a745;">
                        <div class="stat-title">Nghệ sĩ hợp tác</div>
                        <div class="stat-value">${tongSoNgheSi}</div>
                        <i class="fa-solid fa-microphone-lines" style="position:absolute; right:20px; top:20px; color:#f8f9fa; font-size:2.5rem; z-index:0;"></i>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card-mini" style="border-bottom-color: #007bff;">
                        <div class="stat-title">Thể loại nhạc</div>
                        <div class="stat-value">${tongSoTheLoai}</div>
                        <i class="fa-solid fa-compact-disc" style="position:absolute; right:20px; top:20px; color:#f8f9fa; font-size:2.5rem; z-index:0;"></i>
                    </div>
                </div>
            </div>

            
            <div class="music-card shadow-sm">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th class="pl-4">Thông tin bài hát</th>
                                <th>Nghệ sĩ</th>
                                <th>Thể loại</th>
                                <th>Thời lượng</th>
                                <th class="text-center">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${dsNhac}" var="n">
                                <tr>
                                    <td class="pl-4">
                                        <div class="d-flex align-items-center">
                                            <img src="${n.anh}" class="img-cover mr-3" onerror="this.src='https://via.placeholder.com/50'">
                                            <div>
                                                <span class="font-weight-bold text-dark d-block">${n.tennhac}</span>
                                                <small class="text-muted">Mã: #${n.manhac}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="text-dark font-weight-500">${n.nghesi}</span>
                                    </td>
                                    <td>
                                        <span class="badge-cate">${n.maloai}</span> </td>
                                    <td>
                                        <i class="fa-regular fa-clock mr-1 text-muted"></i> 
                                        ${n.thoi_luong}s
                                    </td>
                                    <td class="text-center">
                                       <a href="AdminSuaNhac?id=${n.manhac}" class="btn-action btn-edit">
    <i class="fa-solid fa-pen-to-square"></i>
</a>

<a href="AdminNhac?action=delete&id=${n.manhac}" 
   class="btn-action btn-delete ml-1" 
   onclick="return confirm('Bạn có chắc chắn muốn xóa bài hát này?')">
    <i class="fa-solid fa-trash-can"></i>
</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
            
        </div>
    </main>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>