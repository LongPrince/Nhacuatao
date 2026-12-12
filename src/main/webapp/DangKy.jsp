<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Đăng ký thành viên | Nhaccuatao</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    
    <style>
        * {
            box-sizing: border-box;
            font-family: 'Montserrat', sans-serif;
        }

        body, html {
            margin: 0;
            padding: 0;
            height: 100%;
            width: 100%;
            background-color: #000;
            overflow: hidden;
        }

        .wrapper {
            display: flex;
            width: 100vw;
            height: 100vh;
        }

        /* 1. BANNER HÌNH VUÔNG (Width = Height) */
        .banner-container {
            flex: 0 0 100vh; /* Chiều rộng luôn bằng 100% chiều cao màn hình */
            height: 100vh;
            background-color: #111;
            border-right: 1px solid #333;
        }

        .banner-container img {
            width: 100%;
            height: 100%;
            /* Dùng contain để thấy toàn bộ ảnh quảng cáo, không bị cắt mất chữ */
            object-fit: contain; 
        }

        /* 2. PHẦN FORM ĐĂNG KÝ */
        .form-container {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #0a0a0a;
            padding: 40px;
        }

        .register-box {
            width: 100%;
            max-width: 500px;
            background-color: #111;
            padding: 50px;
            /* KHÔNG BO GÓC */
            border-radius: 0; 
            border: 1px solid #222;
        }

        .register-box h2 {
            color: #fff;
            font-weight: 700;
            font-size: 26px;
            text-transform: uppercase;
            margin-bottom: 30px;
            text-align: center;
            letter-spacing: 1px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            color: #ccc;
            font-size: 13px;
            text-transform: uppercase;
            font-weight: 500;
            margin-bottom: 8px;
            display: block;
        }

        .form-control {
            background-color: #1a1a1a !important;
            border: 1px solid #333 !important;
            color: #fff !important;
            /* KHÔNG BO GÓC */
            border-radius: 0; 
            padding: 12px 15px;
            height: auto;
            font-size: 15px;
        }

        .form-control:focus {
            border-color: #009688 !important;
            box-shadow: none;
        }

        /* Nút bấm vuông vức */
        .btn-submit {
            background-color: #009688;
            color: #fff;
            border: none;
            width: 100%;
            padding: 15px;
            font-weight: 700;
            font-size: 16px;
            border-radius: 0; 
            margin-top: 10px;
            cursor: pointer;
            text-transform: uppercase;
            transition: background 0.3s;
        }

        .btn-submit:hover {
            background-color: #00796b;
        }

        .error-msg {
            color: #ff5252;
            font-size: 14px;
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #ff5252;
            padding: 10px;
        }

        .links {
            margin-top: 25px;
            text-align: center;
            font-size: 14px;
        }

        .links a {
            color: #009688;
            text-decoration: none;
        }

        /* Responsive cho máy tính bảng/điện thoại */
        @media (max-width: 1024px) {
            .banner-container {
                display: none;
            }
        }
    </style>
</head>
<body>

    <div class="wrapper">
        <div class="banner-container">
            <img src="images1/qc1.png" alt="Banner QC">
        </div>

        <div class="form-container">
            <div class="register-box">
                <h2>Đăng ký thành viên</h2>

                <c:if test="${not empty tb}">
                    <div class="error-msg">${tb}</div>
                </c:if>

                <form action="DangKyController" method="post">
                    <div class="form-group">
                        <label>Họ tên</label>
                        <input type="text" name="txthoten" class="form-control" placeholder="Nhập họ và tên" required>
                    </div>

                    <div class="form-group">
                        <label>Số điện thoại</label>
                        <input type="text" name="txtsdt" class="form-control" placeholder="Số điện thoại">
                    </div>

                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="txtemail" class="form-control" placeholder="Địa chỉ email">
                    </div>

                    <div class="form-group">
                        <label>Tên đăng nhập</label>
                        <input type="text" name="txtun" class="form-control" placeholder="Username" required>
                    </div>

                    <div class="form-group">
                        <label>Mật khẩu</label>
                        <input type="password" name="txtpass" class="form-control" placeholder="Mật khẩu" required>
                    </div>

                    <button type="submit" class="btn-submit">Đăng ký ngay</button>
                </form>

                <div class="links">
                    <p style="color:#777">Đã có tài khoản? <a href="DangNhapController">Đăng nhập</a></p>
                    <a href="AdminLoginController" style="font-size: 12px; opacity: 0.7;">Quản trị viên</a>
                </div>
            </div>
        </div>
    </div>

</body>
</html>