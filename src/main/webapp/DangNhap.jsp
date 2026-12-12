<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Đăng nhập | Nhaccuatao</title>
    
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            background-color: #000;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .login-card {
            width: 100%;
            max-width: 420px;
            background-color: #111;
            padding: 30px 30px 40px 30px;
            border-radius: 20px;
            border: 1px solid #222;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
        }
        /* Style cho Logo */
        .logo-box {
            text-align: center;
            margin-bottom: 15px;
        }
        .logo-box img {
            width: 80px; /* Bạn có thể điều chỉnh kích thước logo ở đây */
            height: 80px;
            object-fit: cover;
            border-radius: 50%;
            border: 2px solid #009688;
        }
        .login-card h2 {
            font-weight: 700;
            color: #fff;
            margin-bottom: 25px;
            text-align: center;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 24px;
        }
        .form-group label {
            color: #aaa;
            font-size: 14px;
            margin-bottom: 8px;
        }
        .form-control {
            background-color: #222 !important;
            border: 1px solid #333 !important;
            color: #fff !important;
            border-radius: 10px;
            padding: 12px 15px;
            height: auto;
        }
        .form-control:focus {
            border-color: #009688 !important;
            box-shadow: 0 0 0 0.2rem rgba(0, 150, 136, 0.25);
        }
        .captcha-box {
            display: flex;
            gap: 10px;
            align-items: center;
            margin-top: 10px;
            background: #222;
            padding: 5px;
            border-radius: 10px;
            border: 1px solid #333;
        }
        .captcha-img {
            height: 40px;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-login {
            background-color: #009688;
            border: none;
            color: #fff;
            font-weight: 600;
            padding: 12px;
            border-radius: 25px;
            width: 100%;
            margin-top: 20px;
            transition: all 0.3s;
        }
        .btn-login:hover {
            background-color: #00796b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 150, 136, 0.3);
        }
        .auth-footer {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #888;
        }
        .auth-footer a {
            color: #009688;
            text-decoration: none;
            font-weight: 600;
        }
        .auth-footer a:hover {
            text-decoration: underline;
        }
        .admin-link {
            display: block;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #222;
            font-size: 13px;
        }
        .error-msg {
            background-color: rgba(220, 53, 69, 0.15);
            color: #ff5252;
            padding: 12px;
            border-radius: 10px;
            font-size: 14px;
            margin-bottom: 25px;
            border: 1px solid rgba(220, 53, 69, 0.3);
            display: flex;
            align-items: center;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="logo-box">
            <img src="images1/1.jpg" alt="Logo">
        </div>

        <h2>Nhaccuatao</h2>

        <c:if test="${not empty tb}">
            <div class="error-msg">
                <i class="fa-solid fa-circle-exclamation mr-2"></i> 
                <span>${tb}</span>
            </div>
        </c:if>

        <form action="DangNhapController" method="post">
            <div class="form-group">
                <label>Tên đăng nhập</label>
                <input type="text" name="txtun" class="form-control" 
                       placeholder="Nhập username" 
                       value="${not empty txtun ? txtun : ''}" 
                       required>
            </div>

            <div class="form-group">
                <label>Mật khẩu</label>
                <input type="password" name="txtpass" class="form-control" placeholder="Nhập password" required>
            </div>

            <c:if test="${sessionScope.loginFailCount >= 3 || requestScope.showCaptcha == true}">
                <div class="form-group">
                    <label style="color: #009688;">Xác thực bảo mật</label>
                    <div class="captcha-box">
                        <img src="Captcha" id="captchaImg" class="captcha-img" 
                             title="Click để đổi mã khác"
                             onclick="this.src='Captcha?'+Math.random();">
                        
                        <input type="text" name="txtcaptcha" class="form-control" 
                               placeholder="Mã xác nhận" 
                               style="border: none !important; box-shadow: none !important;" required>
                    </div>
                    <small class="text-muted d-block mt-1">Vui lòng nhập mã bảo vệ.</small>
                </div>
            </c:if>

            <button type="submit" class="btn btn-login">ĐĂNG NHẬP</button>
        </form>

        <div class="auth-footer">
            <div>Chưa có tài khoản? <a href="DangKy.jsp">Đăng ký ngay</a></div>
            
            <div class="admin-link">
                Bạn là quản lý? <a href="AdminLoginController">Đăng nhập với tư cách quản trị viên</a>
            </div>
        </div>
    </div>

</body>
</html>