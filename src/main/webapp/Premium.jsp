<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Premium - Đăng ký ngay</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* Giao diện Dark Mode */
        body {
            background-color: #121212;
            color: #ffffff;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .back-link {
            color: #b3b3b3;
            text-decoration: none;
            font-size: 1.1rem;
            transition: 0.3s;
        }
        .back-link:hover {
            color: white;
            text-decoration: none;
        }

        .pricing-card {
            background-color: #181818;
            border: 1px solid #282828;
            border-radius: 8px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .pricing-card:hover {
            background-color: #282828;
            transform: translateY(-10px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            border-color: #1db954;
        }

        /* --- CSS MỚI: Xử lý trạng thái gói VIP --- */
        
        /* 1. Gói đang sử dụng (Viền xanh, sáng lên) */
        .package-active {
            border: 2px solid #1db954 !important;
            box-shadow: 0 0 20px rgba(29, 185, 84, 0.4);
            transform: scale(1.02); /* Phóng to nhẹ */
        }

        /* 2. Gói bị làm mờ (Khi đã mua gói khác) */
        .package-blurred {
            opacity: 0.4;
            pointer-events: none; /* Không cho click */
            filter: grayscale(100%);
        }
        /* ----------------------------------------- */

        .price-tag {
            font-size: 2.5rem;
            font-weight: 700;
            color: #fff;
        }
        .currency {
            font-size: 1.2rem;
            color: #b3b3b3;
            font-weight: normal;
        }

        .btn-premium {
            background-color: #1db954;
            color: white;
            border-radius: 50px;
            padding: 12px 30px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
            border: none;
            width: 100%;
        }

        .btn-premium:hover {
            background-color: #1ed760;
            transform: scale(1.05);
            color: white;
        }
        
        /* Nút Disabled (cho gói đang dùng) */
        .btn-disabled {
            background-color: #555 !important;
            cursor: not-allowed;
            color: #ccc;
        }

        .feature-list li {
            margin-bottom: 12px;
            color: #b3b3b3;
        }
        .feature-list i {
            color: #1db954;
            margin-right: 10px;
        }
    </style>
</head>
<body>

    <div class="container py-4">
        <a href="HomeController" class="back-link">
            <i class="fa-solid fa-arrow-left"></i> Trở về Trang chủ
        </a>
    </div>

    <div class="container text-center">
        <h1 class="font-weight-bold mb-3">Chọn gói Premium của bạn</h1>
        <p class="text-white-50 mb-5" style="font-size: 1.2rem;">
            Nghe nhạc không giới hạn. Không quảng cáo. Chất lượng Lossless.
        </p>

        <div class="row justify-content-center">
            
            <c:forEach items="${dsgoi}" var="g">
                
                <%-- LOGIC XỬ LÝ TRẠNG THÁI GÓI --%>
                <c:set var="cardClass" value="" />
                <c:set var="btnText" value="Đăng ký ngay" />
                <c:set var="isOwned" value="false" />

                <c:choose>
                    <%-- Trường hợp 1: Đây là gói ĐANG DÙNG --%>
                    <c:when test="${currentMagoi == g.magoi}">
                        <c:set var="cardClass" value="package-active" />
                        <c:set var="btnText" value="Đang sử dụng" />
                        <c:set var="isOwned" value="true" />
                    </c:when>

                    <%-- Trường hợp 2: Đang có VIP nhưng đây là gói KHÁC -> Làm mờ --%>
                    <c:when test="${currentMagoi > 0 && currentMagoi != g.magoi}">
                        <c:set var="cardClass" value="package-blurred" />
                    </c:when>
                </c:choose>
                <%-- KẾT THÚC LOGIC --%>

                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card pricing-card h-100 p-4 ${cardClass}">
                        <div class="card-body d-flex flex-column">
                            
                            <h4 class="text-uppercase font-weight-bold mb-3" style="color: #1db954;">${g.tengoi}</h4>
                            
                            <div class="my-3">
                                <span class="price-tag">
                                    <fmt:formatNumber value="${g.gia}" type="number"/>
                                </span>
                                <span class="currency">₫</span>
                            </div>
                            
                            <p class="text-white-50">Thanh toán một lần</p>

                            <hr style="border-color: #333; width: 100%;">
                            <ul class="list-unstyled text-left feature-list mt-3 flex-grow-1">
                                <li><i class="fa-solid fa-calendar-check"></i> Hạn sử dụng: <b class="text-white">${g.songay} ngày</b></li>
                                <li><i class="fa-solid fa-music"></i> Nghe nhạc chất lượng cao</li>
                                <li><i class="fa-solid fa-ban"></i> Không quảng cáo làm phiền</li>
                                <li><i class="fa-solid fa-download"></i> Tải nhạc nghe Offline</li>
                            </ul>

                            <div class="mt-4">
                                <c:choose>
                                    <%-- Nếu gói này đang được sở hữu -> Hiện nút xám, disable --%>
                                    <c:when test="${isOwned == true}">
                                        <button class="btn btn-premium btn-disabled btn-block" disabled>
                                            <i class="fa-solid fa-check"></i> ${btnText}
                                        </button>
                                    </c:when>

                                    <%-- Nếu chưa đăng nhập --%>
                                    <c:when test="${empty sessionScope.kh}">
                                        <a href="DangNhapController" class="btn btn-outline-light btn-block" style="border-radius: 50px;">
                                            Đăng nhập để mua
                                        </a>
                                    </c:when>

                                    <%-- Nếu đã đăng nhập và chưa mua gói này --%>
                                    <c:otherwise>
                                        <a href="ThanhToanController?magoi=${g.magoi}" class="btn btn-premium btn-block">
                                            ${btnText}
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                        </div>
                    </div>
                </div>
            </c:forEach>

        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>