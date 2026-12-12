<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="images1/logo.png">
    <title>NhacCuaTao - Home</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        /* === THIẾT LẬP NỀN ĐEN TOÀN TRANG === */
        body {
            background-color: #000000; /* Đen tuyền */
            color: #ffffff; /* Chữ trắng */
        }

        /* === GIỮ NGUYÊN CAROUSEL 16:9 === */
        .carousel-item {
            position: relative;
            width: 100%;
            padding-top: 46.25%; 
            overflow: hidden;
        }
        
        .carousel-item img {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Navbar tối màu */
        .navbar {
            background-color: #121212 !important; 
            border-bottom: 1px solid #333;
        }
        .navbar-brand img {
            height: 40px; 
            margin-right: 10px;
            object-fit: contain;
        }

        /* Ô tìm kiếm kiểu Dark */
        .search-box {
            background-color: #242424 !important;
            border: none !important;
            color: white !important;
            border-radius: 20px;
        }
        .search-box::placeholder {
            color: #aaa;
        }

        /* Nút Thể loại kiểu Dark */
        .btn-category {
            border-radius: 20px;
            margin-right: 10px;
            padding: 6px 20px;
            background-color: #181818;
            color: #b3b3b3;
            border: 1px solid #333;
            transition: all 0.3s;
            white-space: nowrap;
        }
        .btn-category:hover, .btn-category.active {
            background-color: #ffffff;
            color: #000000;
            text-decoration: none;
        }

        /* Card bài hát kiểu Dark */
        .music-item {
            background: #121212;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 15px;
            transition: background 0.3s;
            border: 1px solid transparent;
        }
        .music-item:hover {
            background: #282828;
            cursor: pointer;
        }

        .play-btn-icon {
            font-size: 1.8rem;
            color: #1DB954; /* Màu xanh lá đặc trưng của ứng dụng nhạc */
        }

        /* Ẩn thanh cuộn ngang */
        .category-scroll {
            overflow-x: auto;
            white-space: nowrap;
            padding-bottom: 10px;
            scrollbar-width: none;
        }
        .category-scroll::-webkit-scrollbar {
            display: none;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand navbar-dark sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="HomeController">
            <img src="images1/1.png" alt="Logo"> 
            <span class="font-weight-bold">Nhaccuatao</span>
        </a>
        
        <ul class="navbar-nav mr-auto d-none d-md-flex">
            <li class="nav-item active"><a class="nav-link" href="HomeController">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="LibraryController">Library</a></li>
             <li class="nav-item"><a class="nav-link" href="PremiumController">Premium</a></li>
        </ul>

        <form class="form-inline mx-3" action="HomeController" method="get">
            <input class="form-control search-box" type="text" name="txtsearch" placeholder="Tìm kiếm bài hát...">
        </form>

        <ul class="navbar-nav">
            <c:choose>
                <c:when test="${sessionScope.kh != null}">
                    <li class="nav-item dropdown">
                     <a class="nav-link dropdown-toggle" href="#" id="userMenu" data-toggle="dropdown">
                        ${sessionScope.kh.hoten}
                        <c:if test="${sessionScope.kh.vip}">
                            <span class="badge badge-warning ml-1" style="color: #856404; background-color: #fff3cd;">
                                <i class="fa-solid fa-crown"></i> VIP
                            </span>
                        </c:if>
                    </a>
                        <div class="dropdown-menu dropdown-menu-right bg-dark border-secondary">
                            <a class="dropdown-item text-white" href="DangXuatController">Logout</a>
                        </div>
                    </li>
                </c:when>
                <c:otherwise>
                    <li class="nav-item"><a class="nav-link" href="DangNhapController">Login</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </div>
</nav>

<div class="container mt-4">
    <div id="bannerCarousel" class="carousel slide mb-4 shadow rounded overflow-hidden" data-ride="carousel">
        <ol class="carousel-indicators">
            <li data-target="#bannerCarousel" data-slide-to="0" class="active"></li>
            <li data-target="#bannerCarousel" data-slide-to="1"></li>
            <li data-target="#bannerCarousel" data-slide-to="2"></li>
        </ol>

        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="images1/banner1.png" class="d-block w-100" alt="Banner 1">
            </div>
            <div class="carousel-item">
                <img src="images1/banner2.png" class="d-block w-100" alt="Banner 2">
            </div>
            <div class="carousel-item">
                <img src="images1/qc1.png" class="d-block w-100" alt="Banner 3">
            </div>
        </div>

        <a class="carousel-control-prev" href="#bannerCarousel" role="button" data-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        </a>
        <a class="carousel-control-next" href="#bannerCarousel" role="button" data-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
        </a>
    </div>

    <h5 class="mb-3 font-weight-bold">Album / Thể loại</h5>
    <div class="category-scroll mb-4">
        <a href="HomeController" class="btn btn-category ${empty param.ml ? 'active' : ''}">Tất cả</a>
        <c:forEach items="${dsloai}" var="l">
            <a href="HomeController?ml=${l.maloai}" class="btn btn-category ${param.ml == l.maloai ? 'active' : ''}">${l.tenloai}</a>
        </c:forEach>
    </div>

    <h5 class="mb-3 font-weight-bold">
        <c:choose>
            <c:when test="${not empty param.ml}">Đang lọc theo danh mục</c:when>
            <c:otherwise>Gợi ý cho bạn</c:otherwise>
        </c:choose>
    </h5>

    <div class="row">
        <c:forEach items="${dsnhac}" var="n">
            <div class="col-md-6 col-lg-4">
                <div class="music-item d-flex align-items-center">
                    <img src="${n.anh}" class="rounded shadow" style="width: 65px; height: 65px; object-fit: cover;">
                    <div class="ml-3 flex-grow-1 overflow-hidden">
                        <div class="font-weight-bold text-truncate" title="${n.tennhac}">${n.tennhac}</div>
                        <div class="small text-muted text-truncate">${n.nghesi}</div>
                    </div>
                    
                    <div class="play-btn-icon ml-2">
                        <a href="PlayController?manhac=${n.manhac}&ml=${param.ml}" style="color: inherit;">
                            <i class="fa-solid fa-circle-play"></i>
                        </a>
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