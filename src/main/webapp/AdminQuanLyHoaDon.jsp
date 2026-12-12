<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Quản Lý Hóa Đơn - Hệ Thống Quản Trị</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* CSS Cơ bản cho layout */
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; overflow-x: hidden; }
        .main-content { margin-left: 260px; padding: 40px; }
        
        /* Style cho bảng và Card */
        .card { border-radius: 15px; border: none; box-shadow: 0 10px 25px rgba(0,0,0,0.05); overflow: hidden; }
        .table thead th { 
            background-color: #f8f9fa; 
            border-top: none; 
            color: #888; 
            text-transform: uppercase; 
            font-size: 0.75rem; 
            letter-spacing: 1px;
            padding: 15px;
        }
        .table td { padding: 15px; vertical-align: middle !important; }
        
        /* Trạng thái đơn hàng */
        .badge { border-radius: 8px; font-weight: 600; padding: 8px 12px; }
        .badge-warning { background-color: #fff3cd; color: #856404; }
        .badge-success { background-color: #d4edda; color: #155724; }
        .badge-info { background-color: #e1f5fe; color: #0288d1; }
        
        /* Nút thao tác */
        .btn-action { width: 35px; height: 35px; border-radius: 10px; display: inline-flex; align-items: center; justify-content: center; transition: 0.3s; }
        .btn-action:hover { transform: translateY(-3px); box-shadow: 0 5px 10px rgba(0,0,0,0.1); }
    </style>
</head>

<body>

    <jsp:include page="Sidebar.jsp">
        <jsp:param name="active" value="hoadon"/>
    </jsp:include>

    <main class="main-content">
        <div class="container-fluid">
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="font-weight-bold mb-0">Quản Lý Đơn Hàng VIP</h2>
                    <p class="text-muted">Xem và phê duyệt các giao dịch nâng cấp tài khoản.</p>
                </div>
                <button class="btn btn-dark shadow-sm" style="border-radius: 10px;">
                    <i class="fa-solid fa-file-excel mr-2"></i> Xuất Excel
                </button>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger shadow-sm border-0" style="border-radius: 12px;">
                    <i class="fa-solid fa-triangle-exclamation mr-2"></i> ${error}
                </div>
            </c:if>

            <div class="card shadow-sm">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th class="pl-4">Mã đơn</th>
                                    <th>Khách hàng</th>
                                    <th>Gói dịch vụ</th>
                                    <th>Số tiền</th>
                                    <th>Trạng thái</th>
                                    <th class="text-center">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${dsHoaDon}" var="hd">
                                    <tr>
                                        <td class="pl-4"><strong>#${hd.mahd}</strong></td>
                                        <td>
                                            <div class="d-flex flex-column">
                                                <span class="font-weight-bold text-dark">${hd.hoTen}</span>
                                                <small class="text-muted">ID: ${hd.makh}</small>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="badge badge-info">${hd.tenGoi}</span>
                                        </td>
                                        <td>
                                            <span class="font-weight-bold text-dark">
                                                <fmt:formatNumber value="${hd.tongTien}" pattern="#,###"/> đ
                                            </span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${hd.trangThai == 0}">
                                                    <span class="badge badge-warning text-uppercase" style="font-size: 0.7rem;">Chờ duyệt</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-success text-uppercase" style="font-size: 0.7rem;">Đã kích hoạt</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-center">
                                            <c:if test="${hd.trangThai == 0}">
                                                <a href="AdminHoaDonController?action=duyet&mahd=${hd.mahd}&makh=${hd.makh}" 
                                                   class="btn btn-success btn-action" title="Duyệt đơn">
                                                   <i class="fa-solid fa-check"></i>
                                                </a>
                                                <a href="AdminHoaDonController?action=huy&mahd=${hd.mahd}" 
                                                   class="btn btn-danger btn-action ml-1" title="Xóa/Hủy"
                                                   onclick="return confirm('Bạn có chắc muốn xóa hóa đơn #${hd.mahd}?');">
                                                   <i class="fa-solid fa-trash-can"></i>
                                                </a>
                                            </c:if>
                                            
                                            <c:if test="${hd.trangThai == 1}">
                                                <span class="text-success font-weight-bold small">
                                                    <i class="fa-solid fa-circle-check mr-1"></i>Hoàn tất
                                                </span>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            </div>
    </main>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>