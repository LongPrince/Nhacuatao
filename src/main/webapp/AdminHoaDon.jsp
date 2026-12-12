<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
 <link rel="icon" type="image/png" href="images1/logo.png">
<title>Quản Lý Hóa Đơn - Admin</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
    body { background-color: #f2f2f2; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; overflow-x: hidden; }
    
    /* Sidebar */
    .sidebar { height: 100vh; width: 260px; position: fixed; top: 0; left: 0; background-color: #121212; display: flex; flex-direction: column; color: #fff; box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1); z-index: 1000; }
    .sidebar-brand { padding: 20px 25px; font-size: 1.5rem; font-weight: bold; color: white; display: flex; align-items: center; border-bottom: 1px solid #333; }
    .sidebar-brand i { color: #ff5500; font-size: 2rem; margin-right: 10px; }
    .sidebar-menu { flex-grow: 1; padding-top: 20px; list-style: none; padding-left: 0; }
    .sidebar-menu li a { display: block; padding: 15px 25px; color: #b3b3b3; text-decoration: none; transition: 0.3s; font-size: 1rem; border-left: 4px solid transparent; }
    .sidebar-menu li a:hover, .sidebar-menu li a.active { background-color: #1f1f1f; color: #fff; border-left: 4px solid #ff5500; }
    .sidebar-menu li a i { width: 30px; }
    
    /* User Panel */
    .user-panel { background-color: #181818; padding: 20px; border-top: 1px solid #333; }
    .user-info { display: flex; align-items: center; margin-bottom: 15px; }
    .avatar-circle { width: 45px; height: 45px; background-color: #ff5500; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 1.2rem; color: white; margin-right: 12px; }
    .user-details h6 { margin: 0; color: white; font-weight: 600; }
    .user-details small { color: #888; font-size: 0.85rem; }
    .btn-logout { color: #ff5500; text-decoration: none; font-size: 0.9rem; transition: 0.2s; display: block; }
    
    /* Main Content */
    .main-content { margin-left: 260px; padding: 30px; }
    .card-stat { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); border-left: 5px solid #28a745; margin-bottom: 25px; }
    .table-card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); }
    .badge { padding: 8px 12px; font-size: 0.85rem; }
</style>
</head>
<body>

    <nav class="sidebar">
        <div class="sidebar-brand"><i class="fa-brands fa-soundcloud"></i> ADMIN</div>
        <ul class="sidebar-menu">
            <li><a href="AdminHomeController"><i class="fa-solid fa-gauge-high"></i> Tổng quan</a></li>
            <li><a href="AdminHoaDonController" class="active"><i class="fa-solid fa-file-invoice-dollar"></i> Quản lý hóa đơn</a></li>
            <li><a href="AdminNhac"><i class="fa-solid fa-music"></i> Quản lý nhạc</a></li>
            <li><a href="AdminLoai"><i class="fa-solid fa-list"></i> Quản lý thể loại</a></li>
            <li><a href="AdminGOI_VIP"><i class="fa-solid fa-gem"></i> Quản lý gói</a></li>
            <li><a href="AdminUser"><i class="fa-solid fa-users"></i> Quản lý người dùng</a></li>
        </ul>
        <div class="user-panel">
            <div class="user-info">
                <div class="avatar-circle">
                    ${sessionScope.admin != null ? sessionScope.admin.tenDangNhap.substring(0,1).toUpperCase() : 'A'}
                </div>
                <div class="user-details">
                    <h6>${sessionScope.admin.tenDangNhap}</h6>
                    <small>${sessionScope.admin.chucVu}</small>
                </div>
            </div>
            <a href="AdminLoginController?action=logout" class="btn-logout">
                <i class="fa-solid fa-right-from-bracket"></i> Đăng xuất
            </a>
        </div>
    </nav>

    <main class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="font-weight-bold text-dark">Quản Lý Giao Dịch VIP</h3>
            <button class="btn btn-primary btn-sm" onclick="window.print()">
                <i class="fa-solid fa-print"></i> In Báo Cáo
            </button>
        </div>

        <c:if test="${not empty msg}">
            <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm">
                <i class="fa-solid fa-check-circle mr-2"></i> ${msg}
                <button type="button" class="close" data-dismiss="alert">&times;</button>
            </div>
        </c:if>

        <div class="card-stat">
            <h6 class="text-secondary text-uppercase small font-weight-bold">Tổng Doanh Thu Hệ Thống</h6>
            <h2 class="text-success font-weight-bold m-0">
                <fmt:formatNumber value="${tongDoanhThu}" pattern="#,###" /> VNĐ
            </h2>
        </div>

        <div class="table-card">
            <h5 class="mb-4 font-weight-bold"><i class="fa-solid fa-list-ul mr-2 text-primary"></i>Danh sách hóa đơn</h5>

            <c:choose>
                <c:when test="${empty dsHoaDon}">
                    <div class="alert alert-light text-center py-5 border">
                        <i class="fa-solid fa-folder-open fa-3x text-muted mb-3"></i>
                        <p class="text-muted">Chưa có giao dịch nào phát sinh!</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-hover border-bottom">
                            <thead class="thead-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Khách Hàng</th>
                                    <th>Gói VIP</th>
                                    <th>Ngày Lập</th>
                                    <th>Thành Tiền</th>
                                    <th>Trạng Thái</th>
                                    <th class="text-center">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${dsHoaDon}" var="hd">
                                    <tr>
                                        <td class="font-weight-bold text-primary">#${hd.mahd}</td>
                                        <td>${hd.hotenKhach}</td>
                                        <td><span class="badge badge-info">${hd.tenGoi}</span></td>
                                        <td class="text-muted"><fmt:formatDate value="${hd.ngayLap}" pattern="dd/MM/yyyy HH:mm" /></td>
                                        <td class="font-weight-bold text-danger">
                                            <fmt:formatNumber value="${hd.tongTien}" pattern="#,###" /> đ
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${hd.trangThai}">
                                                    <span class="badge badge-success"><i class="fa-solid fa-check mr-1"></i> Đã thanh toán</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-warning text-dark"><i class="fa-solid fa-clock mr-1"></i> Chờ duyệt</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-center">
                                            <c:if test="${!hd.trangThai}">
                                                <a href="AdminHoaDonController?action=duyet&mahd=${hd.mahd}&makh=${hd.makh}" 
                                                   class="btn btn-outline-success btn-sm mx-1" title="Duyệt đơn">
                                                    <i class="fa-solid fa-check"></i> Duyệt
                                                </a>
                                                <a href="AdminHoaDonController?action=huy&mahd=${hd.mahd}" 
                                                   class="btn btn-outline-danger btn-sm mx-1" 
                                                   onclick="return confirm('Bạn có chắc chắn muốn xóa hóa đơn #${hd.mahd}?');">
                                                    <i class="fa-solid fa-trash"></i>
                                                </a>
                                            </c:if>
                                            <c:if test="${hd.trangThai}">
                                                <span class="text-success"><i class="fa-solid fa-circle-check fa-lg"></i></span>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

    

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>