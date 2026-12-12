<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="images1/logo.png">
    <title>NhacCuaTao - Library</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* === ĐỒNG BỘ NỀN ĐEN TUYỀN === */
        body {
            background-color: #000000;
            color: #ffffff;
            font-family: 'Segoe UI', sans-serif;
        }

        /* === NAVBAR CỦA BẠN (GIỮ NGUYÊN) === */
        .navbar {
            background-color: #121212 !important; 
            border-bottom: 1px solid #333;
            padding: 12px 0; /* Thêm chút đệm cho navbar thoáng */
        }
        .navbar-brand img {
            height: 40px;
            margin-right: 10px;
        }
        .search-box {
            background-color: #242424 !important;
            border: none !important;
            color: white !important;
            border-radius: 20px;
            padding-left: 15px;
        }

        /* === STYLE CHO PLAYLIST - LÀM THOÁNG HƠN === */
        .playlist-header {
            padding: 80px 0 60px 0; /* Tăng dãn cách cực thoáng */
            background: linear-gradient(to bottom, #282828 0%, #000000 100%);
            margin: -24px -15px 50px -15px; /* Margin bottom 50px tách biệt với bảng */
            padding-left: 50px;
        }

        .playlist-table {
            background-color: transparent;
            color: #b3b3b3;
            margin-top: 20px;
            border-collapse: separate;
            border-spacing: 0 8px; /* Tạo khoảng cách giữa các hàng */
        }
        
        .playlist-table th {
            border: none;
            border-bottom: 1px solid #282828;
            color: #b3b3b3;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 2px;
            padding-bottom: 20px;
        }

        .playlist-table td {
            border-top: none;
            padding: 20px 15px; /* Tăng padding cực rộng cho hàng */
            vertical-align: middle;
            transition: background 0.2s;
        }

        .playlist-row:hover {
            background-color: rgba(255, 255, 255, 0.1);
            cursor: pointer;
        }

        .song-img {
            width: 55px; /* Tăng size ảnh lên chút */
            height: 55px; 
            object-fit: cover; 
            border-radius: 6px;
        }

        .btn-play-sm {
            color: #1DB954;
            font-size: 2rem; /* Làm nút play to hơn */
            text-decoration: none !important;
        }

        /* Nút phát ngẫu nhiên Spotify Style */
        .btn-spotify {
            background-color: #1DB954;
            border: none;
            color: white !important;
            border-radius: 50px;
            padding: 16px 45px; /* Nút to và dãn rộng */
            font-weight: bold;
            font-size: 15px;
            transition: 0.3s ease;
            text-decoration: none !important;
            display: inline-block;
            letter-spacing: 1px;
        }
        .btn-spotify:hover {
            background-color: #1ed760;
            transform: scale(1.06);
            box-shadow: 0 8px 20px rgba(29, 185, 84, 0.3);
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
            <li class="nav-item"><a class="nav-link" href="HomeController">Home</a></li>
            <li class="nav-item active"><a class="nav-link font-weight-bold" href="LibraryController">Library</a></li>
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

<div class="container">
    <div class="playlist-header d-flex align-items-end">
        <div class="mr-5 d-none d-md-block">
            <div class="shadow-lg" style="width: 230px; height: 230px; background: linear-gradient(135deg, #450af5, #c4efd9); display: flex; align-items: center; justify-content: center; border-radius: 12px;">
                <i class="fa-solid fa-music fa-6x text-white"></i>
            </div>
        </div>
        <div>
            <h6 class="text-uppercase small font-weight-bold" style="letter-spacing: 3px;">Playlist công khai</h6>
            <h1 class="display-2 font-weight-bold mb-3">Thư Viện Nhạc</h1>
            <p class="text-white-50 mt-2" style="font-size: 1.1rem;">Khám phá bộ sưu tập âm nhạc cá nhân của bạn.</p>
            <div class="mt-4">
                <a href="javascript:void(0)" id="btnRandomPlay" class="btn btn-spotify">
                    <i class="fa-solid fa-shuffle mr-2"></i> PHÁT NGẪU NHIÊN
                </a>
            </div>
        </div>
    </div>

    <div class="table-responsive">
        <table class="table playlist-table">
            <thead>
                <tr>
                    <th scope="col" class="text-center" style="width: 60px;">#</th>
                    <th scope="col">Tiêu đề bài hát</th>
                    <th scope="col">Nghệ sĩ</th>
                    <th scope="col" class="text-right" style="padding-right: 35px;"><i class="fa-regular fa-clock"></i></th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${dsnhac}" var="n" varStatus="count">
                    <tr class="playlist-row">
                        <td class="text-center text-muted font-weight-bold">${count.index + 1}</td>
                        <td>
                            <div class="d-flex align-items-center">
                                <img src="${n.anh}" class="song-img mr-3 shadow" alt="cover">
                                <div>
                                    <div class="font-weight-bold text-white" style="font-size: 1.05rem;">${n.tennhac}</div>
                                    <div class="small d-md-none text-muted">${n.nghesi}</div> 
                                </div>
                            </div>
                        </td>
                        <td class="text-muted d-none d-md-table-cell">${n.nghesi}</td>
                        <td class="text-right">
                            <a href="#" class="text-muted mr-4 btn-like"><i class="fa-regular fa-heart"></i></a>
                            <a href="PlayController?manhac=${n.manhac}" class="btn-play-sm mr-2 song-link">
                                <i class="fa-solid fa-circle-play"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<div style="height: 120px;"></div> 

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    /**
     * XỬ LÝ PHÁT NHẠC NGẪU NHIÊN
     * Cơ chế: Quét tất cả bài hát hiện có trong bảng và chọn ngẫu nhiên 1 link để chuyển hướng.
     */
    document.getElementById('btnRandomPlay').addEventListener('click', function() {
        
        // 1. Tìm tất cả các link phát nhạc có class là 'song-link'
        const allSongs = document.querySelectorAll('.song-link');
        
        // 2. Kiểm tra nếu danh sách có bài hát mới thực hiện
        if (allSongs.length > 0) {
            
            // 3. Sử dụng hàm Math.random để lấy một chỉ số (index) ngẫu nhiên
            // Math.floor làm tròn xuống, Math.random() trả về từ 0 đến sát 1
            const randomIndex = Math.floor(Math.random() * allSongs.length);
            
            // 4. Lấy giá trị của thuộc tính 'href' (ví dụ: PlayController?manhac=10)
            const randomSongUrl = allSongs[randomIndex].getAttribute('href');
            
            // 5. Điều hướng trình duyệt sang bài hát ngẫu nhiên đó
            window.location.href = randomSongUrl;
            
        } else {
            // Hiển thị thông báo nếu thư viện trống
            alert("Bạn ơi, danh sách nhạc hiện đang trống!");
        }
    });
</script>

</body>
</html>