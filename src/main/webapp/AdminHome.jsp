<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
     <link rel="icon" type="image/png" href="images1/logo.png">
    <title>Admin Dashboard - Hệ Thống Quản Trị</title> 
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; overflow-x: hidden; }
        
        /* Layout */
        .main-content { margin-left: 260px; padding: 40px; }

        /* Ô tiền nổi khối (3D Elevated Style) */
        .stat-card { 
            background: #ffffff; border-radius: 16px; padding: 25px; border: none;
            box-shadow: 0 10px 25px rgba(0,0,0,0.06), 0 4px 10px rgba(0,0,0,0.04); 
            transition: all 0.3s ease; position: relative;
        }
        .stat-card:hover { transform: translateY(-8px); box-shadow: 0 20px 35px rgba(0,0,0,0.1); }
        .stat-card::after {
            content: ""; position: absolute; bottom: 0; left: 10%; width: 80%; height: 4px; border-radius: 10px 10px 0 0;
        }
        .card-ngay::after { background: #ff5500; }
        .card-thang::after { background: #28a745; }
        .card-nam::after { background: #007bff; }

        .stat-title { font-size: 0.85rem; text-transform: uppercase; color: #888; font-weight: 700; letter-spacing: 0.5px; }
        .stat-value { font-size: 1.7rem; font-weight: 800; color: #2d3436; margin-top: 10px; }
        
        /* Chart Box */
        .chart-box { background: #fff; border-radius: 16px; padding: 30px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
    </style>
</head>
<body>

    <jsp:include page="Sidebar.jsp">
        <jsp:param name="active" value="tongquan"/>
    </jsp:include>

    <main class="main-content">
        <div class="container-fluid">
            <h2 class="font-weight-bold mb-4" style="color: #2d3436;">Dashboard</h2>
            
            <div class="row mb-5">
                <div class="col-md-4">
                    <div class="stat-card card-ngay">
                        <div class="stat-title">Doanh thu hôm nay</div>
                        <div class="stat-value"><fmt:formatNumber value="${dtNgay}" pattern="#,###"/> đ</div>
                        <i class="fa-solid fa-coins" style="position:absolute; right:20px; top:25px; color:#f8f9fa; font-size:2.5rem; z-index: 0;"></i>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card card-thang">
                        <div class="stat-title">Doanh thu tháng này</div>
                        <div class="stat-value"><fmt:formatNumber value="${dtThang}" pattern="#,###"/> đ</div>
                        <i class="fa-solid fa-calendar-days" style="position:absolute; right:20px; top:25px; color:#f8f9fa; font-size:2.5rem; z-index: 0;"></i>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card card-nam">
                        <div class="stat-title">Doanh thu năm nay</div>
                        <div class="stat-value"><fmt:formatNumber value="${dtNam}" pattern="#,###"/> đ</div>
                        <i class="fa-solid fa-chart-line" style="position:absolute; right:20px; top:25px; color:#f8f9fa; font-size:2.5rem; z-index: 0;"></i>
                    </div>
                </div>
            </div>
            
            <div class="row">
                <div class="col-12">
                    <div class="chart-box">
                        <h5 class="font-weight-bold mb-4"><i class="fa-solid fa-chart-bar mr-2" style="color:#ff5500"></i> Lượt đăng ký Gói VIP</h5>
                        <canvas id="barChart" height="100"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </main>

    

    <script>
        const ctx = document.getElementById('barChart').getContext('2d');
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: [<c:forEach items="${thongKeVIP}" var="e">"${e.key}",</c:forEach>],
                datasets: [{
                    label: 'Số lượt đăng ký',
                    data: [<c:forEach items="${thongKeVIP}" var="e">${e.value},</c:forEach>],
                    backgroundColor: '#ff5500',
                    borderRadius: 10,
                    hoverBackgroundColor: '#e64d00'
                }]
            },
            options: {
                responsive: true,
                plugins: { legend: { display: false } },
                scales: { 
                    y: { beginAtZero: true, grid: { color: '#f0f0f0' } },
                    x: { grid: { display: false } }
                }
            }
        });
    </script>
</body>
</html>