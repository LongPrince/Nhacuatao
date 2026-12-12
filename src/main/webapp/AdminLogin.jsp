<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Đăng nhập quản trị - SoundCloud Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            background-color: #121212; /* Nền tối */
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }
        
        .login-card {
            background-color: #1f1f1f; /* Card màu xám đen */
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
            color: white;
            text-align: center;
        }
        
        .logo-icon {
            font-size: 3rem;
            color: #ff5500; /* Màu cam SoundCloud */
            margin-bottom: 20px;
        }
        
        .form-control {
            background-color: #333;
            border: 1px solid #444;
            color: white;
            height: 45px;
        }
        
        .form-control:focus {
            background-color: #333;
            color: white;
            border-color: #ff5500;
            box-shadow: none;
        }
        
        .btn-login {
            background-color: #ff5500;
            border: none;
            color: white;
            font-weight: bold;
            height: 45px;
            width: 100%;
            margin-top: 20px;
            transition: 0.3s;
        }
        
        .btn-login:hover {
            background-color: #e04b00;
            color: white;
        }
        
        .error-msg {
            color: #ff4d4d;
            background-color: rgba(255, 77, 77, 0.1);
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: 0.9rem;
            display: none; /* Ẩn mặc định */
        }
        
        /* Hiện thông báo lỗi nếu có dữ liệu */
        .show-error {
            display: block;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <i class="fa-brands fa-soundcloud logo-icon"></i>
        <h4 class="mb-4">Admin Portal</h4>

        <c:if test="${not empty thongbao}">
            <div class="error-msg show-error">
                <i class="fa-solid fa-triangle-exclamation"></i> ${thongbao}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/AdminLoginController" method="post">
            <div class="form-group text-left">
                <label>Tên đăng nhập</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text" style="background: #333; border: 1px solid #444; color: #888;">
                            <i class="fa-solid fa-user"></i>
                        </span>
                    </div>
                    <input type="text" class="form-control" name="tendn" value="${user_input}" placeholder="Nhập username" required>
                </div>
            </div>
            
            <div class="form-group text-left">
                <label>Mật khẩu</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text" style="background: #333; border: 1px solid #444; color: #888;">
                            <i class="fa-solid fa-lock"></i>
                        </span>
                    </div>
                    <input type="password" class="form-control" name="matkhau" placeholder="Nhập password" required>
                </div>
            </div>
            
            <button type="submit" class="btn btn-login">
                ĐĂNG NHẬP
            </button>
            
            <div class="mt-3 text-muted" style="font-size: 0.8rem;">
                <a href="HomeController" style="color: #888;">Quay về trang chủ khách hàng</a>
            </div>
        </form>
    </div>

</body>
</html>