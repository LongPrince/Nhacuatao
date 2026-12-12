<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
 <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Quản lý Người dùng - Admin </title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --sidebar-width: 250px; --primary-color: #ff5500; }
        body { background: #f8f9fa; display: flex; margin: 0; }
        .main-content { margin-left: var(--sidebar-width); width: calc(100% - var(--sidebar-width)); padding: 30px; }
        .table-card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .stat-card { background: white; border-left: 5px solid var(--primary-color); border-radius: 8px; padding: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
    </style>
</head>
<body>

    <jsp:include page="Sidebar.jsp">
        <jsp:param name="active" value="user"/>
    </jsp:include>

    <div class="main-content">
        <div class="row mb-4">
            <div class="col-md-12 d-flex justify-content-between align-items-center">
                <h3 class="font-weight-bold text-dark">Quản lý Khách hàng</h3>
                <div class="stat-card">
                    <span class="text-muted small">TỔNG THÀNH VIÊN</span>
                    <h4 class="m-0 font-weight-bold text-primary">${tongUser}</h4>
                </div>
            </div>
        </div>

        <div class="table-card">
            <table class="table table-hover">
                <thead class="thead-light">
                    <tr>
                        <th>ID</th>
                        <th>Tên đăng nhập</th>
                        <th>Họ tên</th>
                        <th>Liên hệ</th>
                        <th>Trạng thái VIP</th>
                        <th class="text-right">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${dsUser}" var="kh">
                        <tr>
                            <td class="align-middle">#${kh.makh}</td>
                            <td class="align-middle font-weight-bold">${kh.tendn}</td>
                            <td class="align-middle">${kh.hoten}</td>
                            <td class="align-middle">
                                <small class="d-block text-muted">${kh.email}</small>
                                <small class="d-block text-muted">${kh.sdt}</small>
                            </td>
                            <td class="align-middle">
                                <c:choose>
                                    <c:when test="${not empty kh.ngay_het_han_vip}">
                                        <span class="badge badge-success">VIP - <fmt:formatDate value="${kh.ngay_het_han_vip}" pattern="dd/MM/yyyy"/></span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-light">Thường</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-right align-middle">
                                <a href="AdminUser?action=delete&id=${kh.makh}" 
                                   class="btn btn-sm btn-outline-danger" 
                                   onclick="return confirm('Cảnh báo: Xóa khách hàng này sẽ xóa toàn bộ lịch sử mua hàng liên quan. Chắc chắn xóa?')">
                                    <i class="fa fa-trash-alt"></i> Xóa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <c:if test="${empty dsUser}">
                <div class="text-center p-5">
                    <img src="https://cdn-icons-png.flaticon.com/512/7486/7486744.png" width="80" style="opacity: 0.3">
                    <p class="text-muted mt-3">Chưa có khách hàng nào đăng ký.</p>
                </div>
            </c:if>
        </div>
    </div>

</body>
</html>