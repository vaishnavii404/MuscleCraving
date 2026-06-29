<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard - Muscle Cravings</title>

<!-- CSS Dependencies & Icons Architecture -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<script src="${pageContext.request.contextPath}/js/script.js"></script>

<style>
/* Dashboard Layout Core Overrides */
body {
	margin: 0;
	padding: 0;
	background-color: #030712;
	color: #f3f4f6;
	font-family: 'Plus Jakarta Sans', sans-serif;
}

/* Premium Sidebar Execution Frame */
.sidebar {
	height: 100vh;
	background: #0f172a;
	border-right: 1px solid rgba(255, 255, 255, 0.05);
	padding-top: 30px;
	position: fixed;
	width: 240px;
	z-index: 100;
}

.sidebar-title {
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 800;
	letter-spacing: 1px;
	background: linear-gradient(135deg, #ffffff 40%, #EF6F27 100%);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	margin-bottom: 2rem;
}

.sidebar a {
	color: #9ca3af;
	display: flex;
	align-items: center;
	padding: 14px 24px;
	text-decoration: none;
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 500;
	font-size: 0.95rem;
	transition: all 0.3s ease;
	border-left: 3px solid transparent;
}

.sidebar a i {
	width: 24px;
	font-size: 1.1rem;
	margin-right: 12px;
	transition: transform 0.3s ease;
}

.sidebar a:hover {
	background: rgba(239, 111, 39, 0.05);
	color: #EF6F27;
	border-left-color: #EF6F27;
}

.sidebar a:hover i {
	transform: translateX(3px);
}

/* Admin Metric View Panel Content Container */
.content {
	margin-left: 240px;
	padding: 40px;
}

.content h2 {
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 700;
	letter-spacing: -0.5px;
}

/* Custom Tactical Analytics Box Grids */
.card-box {
	background: #0f172a !important;
	border: 1px solid rgba(255, 255, 255, 0.05) !important;
	border-radius: 16px !important;
	transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
}

.card-box:hover {
	transform: translateY(-5px);
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.4);
}

.card-box.total-orders-card:hover { border-color: rgba(59, 130, 246, 0.4) !important; }
.card-box.revenue-card:hover { border-color: rgba(34, 197, 94, 0.4) !important; }
.card-box.pending-card:hover { border-color: rgba(234, 179, 8, 0.4) !important; }
.card-box.users-card:hover { border-color: rgba(239, 111, 39, 0.4) !important; }

.card-box h5 {
	font-family: 'Space Grotesk', sans-serif;
	font-size: 0.85rem;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 1px;
	color: #9ca3af;
}

.card-box h3 {
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 700;
	font-size: 2rem;
	margin-top: 10px;
	margin-bottom: 0;
	color: #ffffff;
}

.icon-stat-wrapper {
	width: 44px;
	height: 44px;
	border-radius: 10px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 1.2rem;
}
</style>
</head>
<body>

	<!-- Navigation Controls Frame Layout -->
	<div class="sidebar">
		<h3 class="text-center sidebar-title text-uppercase">Console</h3>
		<a href="DashboardServlet"><i class="fa-solid fa-chart-pie"></i> Dashboard</a> 
		<a href="AdminOrdersServlet"><i class="fa-solid fa-dolly"></i> Orders</a> 
		<a href="ViewProductsServlet"><i class="fa-solid fa-utensils"></i> Products</a> 
		<a href="ViewUsersServlet"><i class="fa-solid fa-users"></i> Users</a> 
		<a href="LogoutServlet" class="mt-5 text-danger"><i class="fa-solid fa-power-off"></i> Logout</a>
	</div>

	<!-- Analytics Display Grid Workspace Context Area -->
	<div class="content animate__animated animate__fadeIn">
		<div class="mb-4">
			<span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Operational Overview</span>
			<h2 class="text-gradient-alt">Dashboard Overview</h2>
		</div>

		<div class="row mt-4 g-4">
			
			<!-- Total Orders Card -->
			<div class="col-sm-6 col-md-3">
				<div class="card card-box total-orders-card">
					<div class="card-body p-4">
						<div class="d-flex justify-content-between align-items-center mb-2">
							<h5>Total Orders</h5>
							<div class="icon-stat-wrapper bg-primary bg-opacity-10 text-primary">
								<i class="fa-solid fa-box-open"></i>
							</div>
						</div>
						<h3><%=request.getAttribute("totalOrders")%></h3>
					</div>
				</div>
			</div>

			<!-- Total Revenue Card -->
			<div class="col-sm-6 col-md-3">
				<div class="card card-box revenue-card">
					<div class="card-body p-4">
						<div class="d-flex justify-content-between align-items-center mb-2">
							<h5>Total Revenue</h5>
							<div class="icon-stat-wrapper bg-success bg-opacity-10 text-success">
								<i class="fa-solid fa-indian-rupee-sign"></i>
							</div>
						</div>
						<h3 class="text-success">₹<%=request.getAttribute("revenue")%></h3>
					</div>
				</div>
			</div>

			<!-- Pending Orders Card -->
			<div class="col-sm-6 col-md-3">
				<div class="card card-box pending-card">
					<div class="card-body p-4">
						<div class="d-flex justify-content-between align-items-center mb-2">
							<h5>Pending Orders</h5>
							<div class="icon-stat-wrapper bg-warning bg-opacity-10 text-warning">
								<i class="fa-solid fa-clock-rotate-left"></i>
							</div>
						</div>
						<h3 class="text-warning"><%=request.getAttribute("pendingOrders")%></h3>
					</div>
				</div>
			</div>

			<!-- Total Users Card -->
			<div class="col-sm-6 col-md-3">
				<div class="card card-box users-card">
					<div class="card-body p-4">
						<div class="d-flex justify-content-between align-items-center mb-2">
							<h5>Total Users</h5>
							<div class="icon-stat-wrapper bg-info bg-opacity-10 text-info">
								<i class="fa-solid fa-user-gear"></i>
							</div>
						</div>
						<h3><%=request.getAttribute("totalUsers")%></h3>
					</div>
				</div>
			</div>
			
		</div>
	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>