<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Quản lý Thể loại - Admin</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root { 
            --sidebar-width: 250px; /* Điều chỉnh con số này cho khớp với Sidebar của bạn */
            --primary-color: #ff5500; 
        }

        body { 
            background: #f8f9fa; 
            margin: 0;
            display: flex; /* Sử dụng Flexbox để Sidebar và Nội dung nằm cạnh nhau */
        }

        /* FIX: Đẩy nội dung sang phải để không bị Sidebar che */
        .main-content {
            margin-left: var(--sidebar-width);
            width: calc(100% - var(--sidebar-width));
            padding: 30px;
            min-height: 100vh;
            transition: all 0.3s;
        }

        /* Card chứa bảng dữ liệu */
        .table-card { 
            background: white; 
            border-radius: 12px; 
            padding: 20px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            border: none;
        }

        /* Nút bấm phong cách chuyên nghiệp */
        .btn-main { 
            background: var(--primary-color); 
            color: white; 
            border-radius: 8px; 
            font-weight: 600; 
            padding: 10px 20px;
            border: none;
        }
        .btn-main:hover { background: #e64d00; color: white; }

        /* Kiểu dáng cho tiêu đề bảng */
        .thead-custom { background-color: #f1f3f5; color: #495057; }
        .align-middle { vertical-align: middle !important; }
    </style>
</head>
<body>

    <jsp:include page="Sidebar.jsp">
        <jsp:param name="active" value="loai"/>
    </jsp:include>

    <div class="main-content">
        <div class="container-fluid">
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="font-weight-bold m-0 text-dark">Quản lý Thể loại</h2>
                    <p class="text-muted small">Cập nhật và quản lý danh mục âm nhạc hệ thống</p>
                </div>
                
                <button class="btn btn-main shadow-sm" onclick="openAddModal()">
                    <i class="fa fa-plus-circle mr-2"></i>Thêm thể loại mới
                </button>
            </div>

            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="p-3 bg-white rounded shadow-sm border-left border-primary">
                        <span class="text-muted small uppercase d-block">Tổng số loại</span>
                        <h4 class="m-0 font-weight-bold">${tongLoai}</h4>
                    </div>
                </div>
            </div>

            <div class="table-card">
                <table class="table table-hover">
                    <thead class="thead-custom">
                        <tr>
                            <th width="10%">ID</th>
                            <th>Tên thể loại nhạc</th>
                            <th width="20%" class="text-right">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${dsLoai}" var="l">
                            <tr>
                                <td class="align-middle text-secondary font-weight-bold">#${l.maloai}</td>
                                <td class="align-middle">
                                    <span class="badge badge-light p-2" style="font-size: 1rem;">${l.tenloai}</span>
                                </td>
                                <td class="text-right align-middle">
                                    <button class="btn btn-sm btn-outline-info mr-2" 
                                            onclick="openEditModal('${l.maloai}', '${l.tenloai}')">
                                        <i class="fa fa-edit mr-1"></i>Sửa
                                    </button>
                                    
                                    <a href="AdminLoai?action=delete&id=${l.maloai}" 
                                       class="btn btn-sm btn-outline-danger" 
                                       onclick="return confirm('Bạn có chắc chắn muốn xóa thể loại này?')">
                                        <i class="fa fa-trash-alt mr-1"></i>Xóa
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="modal fade" id="loaiModal" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content" style="border-radius: 15px;">
                <form action="AdminLoai" method="post">
                    <div class="modal-header border-0">
                        <h5 class="modal-title font-weight-bold" id="modalTitle">Tiêu đề</h5>
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                    </div>
                    <div class="modal-body px-4">
                        <input type="hidden" name="txtMaloai" id="m_maloai">
                        
                        <div class="form-group">
                            <label class="text-muted small font-weight-bold">TÊN THỂ LOẠI</label>
                            <input type="text" name="txtTenloai" id="m_tenloai" 
                                   class="form-control form-control-lg" 
                                   placeholder="Ví dụ: Nhạc trẻ, Bolero..." required>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-light px-4" data-dismiss="modal">Hủy bỏ</button>
                        <button type="submit" class="btn btn-main px-4">Xác nhận Lưu</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // JAVASCRIPT: Hàm xử lý khi nhấn nút THÊM MỚI
        function openAddModal() {
            // Thay đổi tiêu đề modal
            document.getElementById('modalTitle').innerText = "Thêm thể loại nhạc mới";
            
            // Xóa trắng các ô nhập liệu
            document.getElementById('m_maloai').value = ""; 
            document.getElementById('m_tenloai').value = "";
            
            // Hiển thị Modal lên màn hình
            $('#loaiModal').modal('show');
        }

        // JAVASCRIPT: Hàm xử lý khi nhấn nút SỬA
        // id và name được truyền từ vòng lặp c:forEach ở trên xuống
        function openEditModal(id, name) {
            // Thay đổi tiêu đề sang chế độ sửa
            document.getElementById('modalTitle').innerText = "Chỉnh sửa thông tin thể loại";
            
            // Đổ dữ liệu hiện tại vào các ô input trong Modal
            document.getElementById('m_maloai').value = id;   
            document.getElementById('m_tenloai').value = name; 
            
            // Hiển thị Modal lên màn hình
            $('#loaiModal').modal('show');
        }
    </script>
</body>
</html>