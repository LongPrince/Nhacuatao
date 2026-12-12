<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Đang phát: ${n.tennhac}</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    
    <style>
        /* THIẾT LẬP NỀN ĐEN TUYỀN */
        body {
            background-color: #000000;
            color: white;
            height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            font-family: 'Segoe UI', sans-serif;
        }

        /* ĐĨA THAN XOAY */
        .disk-wrapper {
            width: 280px; height: 280px;
            margin-bottom: 40px;
            position: relative;
        }
        .disk {
            width: 100%; height: 100%;
            border-radius: 50%;
            background-image: url('${n.anh}');
            background-size: cover;
            background-position: center;
            border: 10px solid #181818;
            box-shadow: 0 0 50px rgba(29, 185, 84, 0.15);
            animation: spin 15s linear infinite;
            animation-play-state: running; 
        }
        @keyframes spin { 100% { transform: rotate(360deg); } }

        /* THANH ĐIỀU KHIỂN */
        .controls { width: 90%; max-width: 450px; text-align: center; }
        
        /* Thanh thời gian */
        .progress-container { 
            width: 100%; display: flex; align-items: center; 
            font-size: 0.8rem; color: #b3b3b3; margin-bottom: 25px;
        }
         /* Hiển thị tiến trình bài hát cho phép tua tới tua lui */
        input[type="range"] {
            flex-grow: 1; margin: 0 15px; cursor: pointer; accent-color: #1db954;
            height: 4px;
        }
        
        /* Các nút chức năng */
        .btn-control {
            background: none; border: none; color: #b3b3b3;
            font-size: 1.5rem; margin: 0 15px; cursor: pointer;
            transition: 0.3s; text-decoration: none !important;
        }
        /* Khi nút được kích hoạt (Shuffle/Repeat) sẽ sáng màu xanh */
        .btn-control.active { color: #1db954; }
        .btn-control:hover { color: white; }
        
        /* Nút Play/Pause chính màu xanh */
        .btn-play { font-size: 3.8rem; color: #1db954; }
        .btn-play:hover { transform: scale(1.05); color: #1ed760; }

        /* Nút quay lại góc màn hình */
        .back-home {
            position: absolute; top: 30px; left: 30px;
            color: #b3b3b3; text-decoration: none !important;
            font-size: 1.1rem;
        }
        .back-home:hover { color: white; }
    </style>
</head>
<body>

    <a href="HomeController" class="back-home">
        <i class="fa-solid fa-chevron-down mr-2"></i> Trở về
    </a>

    <div class="disk-wrapper">
        <div class="disk" id="cdDisk"></div>
    </div>

    <div class="text-center px-3 mb-4">
        <h2 class="font-weight-bold mb-1">${n.tennhac}</h2>
        <p class="text-muted" style="font-size: 1.1rem;">${n.nghesi}</p>
    </div>

    <div class="controls">
        <audio id="audioPlayer" autoplay src="${n.music}"></audio>

        <div class="progress-container">
            <span id="currentTime">0:00</span>
            <input type="range" id="progressBar" value="0" min="0" max="100">
            <span id="durationTime">0:00</span>
        </div>

        <div class="d-flex justify-content-center align-items-center">
            
            <button class="btn-control" id="shuffleBtn" title="Phát ngẫu nhiên">
                <i class="fa-solid fa-shuffle"></i>
            </button>

            <a href="PlayController?manhac=${backId}${activeMaloai != null ? '&ml=' : ''}${activeMaloai}" class="btn-control">
                <i class="fa-solid fa-backward-step"></i>
            </a>

            <div class="btn-control btn-play" onclick="togglePlay()">
                <i id="playIcon" class="fa-solid fa-circle-pause"></i>
            </div>

            <a href="PlayController?manhac=${nextId}${activeMaloai != null ? '&ml=' : ''}${activeMaloai}" class="btn-control" id="nextBtn">
                <i class="fa-solid fa-forward-step"></i>
            </a>

            <button class="btn-control" id="repeatBtn" title="Lặp lại">
                <i class="fa-solid fa-repeat"></i>
            </button>
            
        </div>
    </div>

    <script>
        const audio = document.getElementById("audioPlayer");
        const disk = document.getElementById("cdDisk");
        const playIcon = document.getElementById("playIcon");
        const progressBar = document.getElementById("progressBar");
        const repeatBtn = document.getElementById("repeatBtn");
        const shuffleBtn = document.getElementById("shuffleBtn");

        let isRepeat = false;
        let isShuffle = false;

        // Xử lý Phát/Tạm dừng
        function togglePlay() {
            if (audio.paused) {
                audio.play();
                playIcon.className = "fa-solid fa-circle-pause";
                disk.style.animationPlayState = "running";
            } else {
                audio.pause();
                playIcon.className = "fa-solid fa-circle-play";
                disk.style.animationPlayState = "paused";
            }
        }

        // Cập nhật thanh trượt theo thời gian nhạc
        audio.ontimeupdate = function() {
            if (audio.duration) {
                const progressPercent = (audio.currentTime / audio.duration) * 100;
                progressBar.value = progressPercent;
                document.getElementById("currentTime").textContent = formatTime(audio.currentTime);
                document.getElementById("durationTime").textContent = formatTime(audio.duration);
            }
        };

        // Xử lý khi người dùng kéo thanh trượt (tua nhạc)
        progressBar.oninput = function() {
            audio.currentTime = (audio.duration / 100) * progressBar.value;
        };

        // Chế độ Lặp lại
        repeatBtn.onclick = function() {
            isRepeat = !isRepeat;
            repeatBtn.classList.toggle("active", isRepeat);
            if(isRepeat) { isShuffle = false; shuffleBtn.classList.remove("active"); }
        };

        // Chế độ Phát ngẫu nhiên
        shuffleBtn.onclick = function() {
            isShuffle = !isShuffle;
            shuffleBtn.classList.toggle("active", isShuffle);
            if(isShuffle) { isRepeat = false; repeatBtn.classList.remove("active"); }
        };

        // Xử lý khi bài hát kết thúc
        audio.onended = function() {
            if (isRepeat) {
                // Nếu bật lặp lại: Phát lại từ đầu
                audio.play();
            } else {
                // Nếu bình thường hoặc Shuffle: Tự động chuyển bài tiếp theo
                // (Lưu ý: Logic shuffle thực tế nên xử lý ở Servlet để chọn mã nhạc ngẫu nhiên)
                document.getElementById("nextBtn").click();
            }
        };

        // Định dạng thời gian (0:00)
        function formatTime(seconds) {
            const m = Math.floor(seconds / 60);
            const s = Math.floor(seconds % 60);
            return m + ":" + (s < 10 ? "0" : "") + s;
        }
    </script>
</body>
</html>