<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xác nhận thanh toán | Techcombank</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        :root { 
            --tcb-red: #E31837; 
            --tcb-dark: #212121; 
            --tcb-gray: #757575;
            --bg-body: #f0f2f5;
        }
        body { background-color: var(--bg-body); font-family: 'Segoe UI', sans-serif; color: var(--tcb-dark); }
        .payment-container { max-width: 1100px; margin: 60px auto; }
        
        /* Cấu trúc Card chính */
        .main-wrapper { 
            background: white; 
            border-radius: 30px; 
            overflow: hidden; 
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.15); 
            display: flex;
            flex-wrap: wrap;
        }

        /* Bên trái: Thông tin dãn cách rộng */
        .left-side { flex: 1; padding: 60px; min-width: 450px; }
        .logo-box { margin-bottom: 50px; }
        .logo-box img { height: 35px; }

        .title-section { margin-bottom: 45px; }
        .title-section h2 { font-weight: 800; font-size: 1.8rem; color: var(--tcb-dark); }
        
        /* Khối thông tin riêng biệt */
        .info-card { 
            background: #f8fafc; 
            border-radius: 20px; 
            padding: 30px; 
            margin-bottom: 30px; /* Tạo khoảng cách giữa các khối lớn */
            border: 1px solid #edf2f7;
        }
        .info-card-title { 
            font-size: 0.75rem; 
            text-transform: uppercase; 
            font-weight: 700; 
            color: var(--tcb-red); 
            margin-bottom: 25px; 
            letter-spacing: 1.5px;
            display: block;
        }

        .row-item { 
            display: flex; 
            justify-content: space-between; 
            margin-bottom: 20px; /* Dãn cách giữa các dòng thông tin con */
        }
        .row-item:last-child { margin-bottom: 0; }
        .label { color: var(--tcb-gray); font-size: 0.9rem; font-weight: 500; }
        .value { font-weight: 700; font-size: 1rem; color: var(--tcb-dark); }
        .value.price { font-size: 1.4rem; color: var(--tcb-red); }

        /* Bên phải: QR Panel */
        .right-side { 
            flex: 0 0 420px; 
            background: var(--tcb-red); 
            padding: 60px 40px; 
            display: flex; 
            flex-direction: column; 
            align-items: center; 
            justify-content: center;
            color: white;
        }

        .qr-frame { 
            background: white; 
            padding: 25px; 
            border-radius: 25px; 
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.2);
            margin-bottom: 40px;
            position: relative;
        }
        .qr-frame img { width: 250px; height: 250px; display: block; }

        .noidung-box { 
            background: rgba(255,255,255,0.15); 
            border: 2px dashed rgba(255,255,255,0.4); 
            border-radius: 15px; 
            padding: 20px; 
            width: 100%; 
            text-align: center;
        }
        .noidung-box .nd-label { font-size: 0.7rem; font-weight: 700; opacity: 0.8; margin-bottom: 10px; display: block; }
        .noidung-box .nd-code { font-family: 'Courier New', monospace; font-size: 1.5rem; font-weight: 800; }

        .btn-confirm { 
            background: var(--tcb-red); 
            color: white; 
            border: none; 
            width: 100%; 
            padding: 20px; 
            border-radius: 15px; 
            font-weight: 800; 
            font-size: 1.1rem; 
            margin-top: 20px;
            transition: 0.3s;
            box-shadow: 0 10px 15px -3px rgba(227, 24, 55, 0.3);
        }
        .btn-confirm:hover { background: #c1142d; transform: translateY(-3px); color: white; }

        /* Trạng thái chờ */
        .overlay-waiting {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(255,255,255,0.95); z-index: 10;
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            border-radius: 25px; color: var(--tcb-dark);
        }

        @media (max-width: 992px) {
            .right-side { flex: 1 0 100%; }
            .payment-container { margin: 20px auto; }
        }
    </style>
</head>
<body>

<div class="container payment-container">
    <div class="main-wrapper">
        
        <div class="left-side">
            <div class="logo-box">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/7/7c/Techcombank_logo.png/640px-Techcombank_logo.png" alt="Techcombank">
           		 <img src="images1/2.png" alt="Logo">
            </div>

            <div class="title-section">
                <h2>Xác nhận thanh toán</h2>
                <p class="text-muted">Vui lòng kiểm tra kỹ thông tin trước khi chuyển khoản</p>
            </div>

            <div class="info-card">
                <span class="info-card-title"><i class="fas fa-user-circle mr-2"></i> Thông tin khách hàng</span>
                <div class="row-item">
                    <span class="label">Họ tên khách hàng</span>
                    <span class="value">${sessionScope.kh.hoten}</span>
                </div>
                <div class="row-item">
                    <span class="label">Tên đăng nhập</span>
                    <span class="value">@${sessionScope.kh.tendn}</span>
                </div>
            </div>

            <div class="info-card">
                <span class="info-card-title"><i class="fas fa-file-invoice-dollar mr-2"></i> Chi tiết giao dịch</span>
                <div class="row-item">
                    <span class="label">Ngân hàng thụ hưởng</span>
                    <span class="value">Techcombank</span>
                </div>
                <div class="row-item">
                    <span class="label">Số tài khoản</span>
                    <span class="value text-primary" style="letter-spacing: 1px;">1111 8386 6868</span>
                </div>
                <div class="row-item">
                    <span class="label">Chủ tài khoản</span>
                    <span class="value">DANG VAN LONG</span>
                </div>
                <div class="row-item">
                    <span class="label">Gói dịch vụ</span>
                    <span class="value">${g.tengoi} (${g.songay} ngày)</span>
                </div>
            </div>

            <div class="d-flex justify-content-between align-items-center p-2">
                <span class="label font-weight-bold">TỔNG TIỀN THANH TOÁN</span>
                <span class="value price"><fmt:formatNumber value="${g.gia}" /> VNĐ</span>
            </div>

            <c:choose>
                <c:when test="${param.isWaiting == 'true'}">
                    <div class="alert alert-light border mt-4 p-3 text-center" style="border-radius: 12px;">
                        <i class="fas fa-spinner fa-spin text-danger mr-2"></i> Đang chờ xác nhận từ ngân hàng...
                    </div>
                </c:when>
                <c:otherwise>
                    <form action="ThanhToanController" method="post">
                        <input type="hidden" name="magoi" value="${g.magoi}">
                        <input type="hidden" name="gia" value="${g.gia}">
                        <input type="hidden" name="description" value="${description}">
                        <button type="submit" class="btn btn-confirm">
                            XÁC NHẬN ĐÃ CHUYỂN KHOẢN
                        </button>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="right-side">
            <h5 class="font-weight-bold mb-4">QUÉT MÃ ĐỂ THANH TOÁN</h5>
            
            <div class="qr-frame">
                <img src="https://img.vietqr.io/image/TCB-111183866868-compact.png?amount=${g.gia}&addInfo=${description}&accountName=DANG%20VAN%20LONG" alt="VietQR">
                
                <c:if test="${param.isWaiting == 'true'}">
                    <div class="overlay-waiting">
                        <i class="fas fa-sync fa-spin fa-3x text-danger mb-3"></i>
                        <h6 class="font-weight-bold">ĐANG KIỂM TRA</h6>
                    </div>
                </c:if>
            </div>

            <div class="noidung-box">
                <span class="nd-label">NỘI DUNG CHUYỂN KHOẢN (BẮT BUỘC)</span>
                <div class="nd-code">${description}</div>
            </div>

            <p class="mt-5 small opacity-75 text-center">
                <i class="fas fa-info-circle mr-1"></i> Hệ thống sẽ tự động kích hoạt gói VIP sau khi nhận được tiền.
            </p>
        </div>
    </div>
</div>

<script>
    <c:if test="${param.isWaiting == 'true'}">
    const checkPayment = setInterval(() => {
        fetch('CheckStatus?maGD=${description}')
            .then(res => res.json())
            .then(data => {
                if(data.isUpdatedFromBank) {
                    clearInterval(checkPayment);
                    alert("Thanh toán thành công! Gói VIP đã được kích hoạt.");
                    window.location.href = "HomeController";
                }
            });
    }, 3000);
    </c:if>
</script>

</body>
</html>