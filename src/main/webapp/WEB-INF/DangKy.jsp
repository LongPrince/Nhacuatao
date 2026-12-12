<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng ký | Nhaccuatao</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-black text-white">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-5 p-4 bg-dark rounded-lg">
                <h2 class="text-center">Đăng Ký</h2>
                <form action="DangKyController" method="post">
                    <div class="form-group">
                        <label>Họ tên</label>
                        <input type="text" name="txthoten" class="form-control bg-secondary text-white" required>
                    </div>
                    <div class="form-group">
                        <label>Số điện thoại</label>
                        <input type="text" name="txtsdt" class="form-control bg-secondary text-white">
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="txtemail" class="form-control bg-secondary text-white">
                    </div>
                    <div class="form-group">
                        <label>Tên đăng nhập</label>
                        <input type="text" name="txtun" class="form-control bg-secondary text-white" required>
                    </div>
                    <div class="form-group">
                        <label>Mật khẩu</label>
                        <input type="password" name="txtpass" class="form-control bg-secondary text-white" required>
                    </div>
                    <button type="submit" class="btn btn-success btn-block rounded-pill">Đăng Ký</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>