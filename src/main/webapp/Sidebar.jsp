<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.sidebar {
	height: 100vh;
	width: 260px;
	position: fixed;
	top: 0;
	left: 0;
	background-color: #121212;
	display: flex;
	flex-direction: column;
	color: #fff;
	box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
	z-index: 1000;
}

.sidebar-brand {
	padding: 20px 25px;
	font-size: 1.5rem;
	font-weight: bold;
	color: white;
	display: flex;
	align-items: center;
	border-bottom: 1px solid #333;
}

.sidebar-brand i {
	color: #ff5500;
	font-size: 2rem;
	margin-right: 10px;
}

.sidebar-menu {
	flex-grow: 1;
	padding-top: 20px;
	list-style: none;
	padding-left: 0;
}

.sidebar-menu li a {
	display: block;
	padding: 15px 25px;
	color: #b3b3b3;
	text-decoration: none;
	transition: 0.3s;
	font-size: 1rem;
	border-left: 4px solid transparent;
}

.sidebar-menu li a:hover, .sidebar-menu li a.active {
	background-color: #1f1f1f;
	color: #fff;
	border-left: 4px solid #ff5500;
}

.sidebar-menu li a i {
	width: 30px;
}

.user-panel {
	background-color: #181818;
	padding: 20px;
	border-top: 1px solid #333;
}

.user-info {
	display: flex;
	align-items: center;
	margin-bottom: 15px;
}

.avatar-circle {
	width: 45px;
	height: 45px;
	background-color: #ff5500;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: bold;
	font-size: 1.2rem;
	color: white;
	margin-right: 12px;
}

.user-details h6 {
	margin: 0;
	color: white;
	font-weight: 600;
}

.user-details small {
	color: #888;
	font-size: 0.85rem;
}

.btn-logout {
	color: #ff5500;
	text-decoration: none;
	font-size: 0.9rem;
	transition: 0.2s;
	display: block;
}

.btn-logout:hover {
	color: #ff7733;
	text-decoration: underline;
}
</style>

<nav class="sidebar">
	<div class="sidebar-brand">
		<i class="fa-brands fa-soundcloud"></i> ADMIN
	</div>

	<ul class="sidebar-menu">
		<li><a href="AdminHomeController"
			class="${param.active == 'tongquan' ? 'active' : ''}"> <i
				class="fa-solid fa-gauge-high"></i> Tổng quan
		</a></li>
		<li><a href="AdminHoaDonController"
			class="${param.active == 'hoadon' ? 'active' : ''}"> <i
				class="fa-solid fa-file-invoice-dollar"></i> Quản lý hóa đơn
		</a></li>
		<li><a href="AdminNhac"
			class="${param.active == 'nhac' ? 'active' : ''}"><i
				class="fa-solid fa-music"></i> Quản lý nhạc </a></li>
		<li><a href="AdminLoai"
			class="${param.active == 'loai' ? 'active' : ''}"><i
				class="fa-solid fa-list"></i> Quản lý thể loại</a></li>
		<li><a href="AdminGoi"
			class="${param.active == 'goi' ? 'active' : ''}"><i
				class="fa-solid fa-gem"></i> Quản lý gói</a></li>
		<li><a href="AdminUser"
			class="${param.active == 'user' ? 'active' : ''}"><i
				class="fa-solid fa-users"></i> Quản lý người dùng</a></li>
	</ul>

	<div class="user-panel">
		<div class="user-info">
			<div class="avatar-circle">${sessionScope.admin != null ? sessionScope.admin.tenDangNhap.substring(0,1).toUpperCase() : 'A'}
			</div>
			<div class="user-details">
				<h6>${sessionScope.admin.tenDangNhap}</h6>
				<small>${sessionScope.admin.chucVu}</small>
			</div>
		</div>
		<a href="HomeController?action=logout" class="btn-logout"> <i
			class="fa-solid fa-right-from-bracket"></i> Đăng xuất
		</a>
	</div>
</nav>