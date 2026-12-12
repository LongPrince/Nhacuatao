<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
        <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Quản lý Gói VIP</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --sidebar-width: 250px; --primary-color: #ff5500; }
        body { background: #f8f9fa; display: flex; margin: 0; }
        .main-content { margin-left: var(--sidebar-width); width: calc(100% - var(--sidebar-width)); padding: 30px; }
        .table-card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .btn-main { background: var(--primary-color); color: white; border-radius: 8px; font-weight: 600; padding: 10px 20px; border: none; }
        .btn-main:hover { background: #e64d00; color: white; }
    </style>
</head>
<body>

    <jsp:include page="Sidebar.jsp">
        <jsp:param name="active" value="goi"/>
    </jsp:include>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="font-weight-bold text-dark">Quản lý Gói VIP</h3>
            <button class="btn btn-main shadow-sm" onclick="openAddModal()">
                <i class="fa fa-plus-circle mr-2"></i>Thêm gói VIP
            </button>
        </div>

        <div class="table-card">
            <table class="table table-hover">
                <thead class="thead-light">
                    <tr>
                        <th>ID</th>
                        <th>Tên Gói</th>
                        <th>Thời Hạn</th>
                        <th>Giá Tiền</th>
                        <th class="text-right">Hành Động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${dsGoi}" var="g">
                        <tr>
                            <td class="align-middle text-muted">#${g.magoi}</td>
                            <td class="align-middle font-weight-bold">${g.tengoi}</td>
                            <td class="align-middle">${g.songay} ngày</td>
                            <td class="align-middle text-danger font-weight-bold">
                                <fmt:formatNumber value="${g.gia}" type="currency" currencySymbol="₫"/>
                            </td>
                            <td class="text-right align-middle">
                                <button class="btn btn-sm btn-outline-info mr-2" 
                                        onclick="openEditModal('${g.magoi}', '${g.tengoi}', '${g.songay}', '${g.gia}')">
                                    <i class="fa fa-edit"></i>
                                </button>
                                <a href="AdminGoi?action=delete&id=${g.magoi}" 
                                   class="btn btn-sm btn-outline-danger" 
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa?')">
                                    <i class="fa fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <div class="modal fade" id="goiModal" tabindex="-1" role="dialog">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content" style="border-radius: 15px;">
                <form action="AdminGoi" method="post">
                    <div class="modal-header border-0 bg-light">
                        <h5 class="modal-title font-weight-bold" id="modalTitle">Cập nhật Gói</h5>
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                    </div>
                    <div class="modal-body p-4">
                        <input type="hidden" name="txtMagoi" id="m_magoi">
                        <div class="form-group">
                            <label class="small font-weight-bold">TÊN GÓI</label>
                            <input type="text" name="txtTengoi" id="m_tengoi" class="form-control" required>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">SỐ NGÀY</label>
                                    <input type="number" name="txtSongay" id="m_songay" class="form-control" required min="1">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">GIÁ (VNĐ)</label>
                                    <input type="number" name="txtGia" id="m_gia" class="form-control" required min="0">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0 bg-light">
                        <button type="submit" class="btn btn-main btn-block">Lưu Thông Tin</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function openAddModal() {
            document.getElementById('modalTitle').innerText = "Thêm Gói VIP Mới";
            document.getElementById('m_magoi').value = "";
            document.getElementById('m_tengoi').value = "";
            document.getElementById('m_songay').value = "";
            document.getElementById('m_gia').value = "";
            $('#goiModal').modal('show');
        }

        function openEditModal(ma, ten, ngay, gia) {
            document.getElementById('modalTitle').innerText = "Chỉnh Sửa Gói VIP";
            document.getElementById('m_magoi').value = ma;
            document.getElementById('m_tengoi').value = ten;
            document.getElementById('m_songay').value = ngay;
            document.getElementById('m_gia').value = gia;
            $('#goiModal').modal('show');
        }
    </script>
</body>
</html>