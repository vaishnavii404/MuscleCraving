<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.musclecraving.model.Order"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Orders - Muscle Cravings</title>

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

/* Premium Sidebar Execution Frame (Matches Dashboard exactly) */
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

/* Content Container Layout */
.content {
	margin-left: 240px;
	padding: 40px;
}

.content h2 {
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 700;
	letter-spacing: -0.5px;
}

/* Custom Interactive Order Card Dashboard Elements */
.order-card {
	background: #0f172a !important;
	border: 1px solid rgba(255, 255, 255, 0.05) !important;
	border-radius: 16px !important;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
	transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1) !important;
}

.order-card:hover {
	transform: translateY(-4px);
	border-color: rgba(239, 111, 39, 0.3) !important;
	box-shadow: 0 12px 30px rgba(0, 0, 0, 0.3);
}

/* Modern Minimalist Select Menu Style Mapping */
.order-card .form-select-sm {
	background-color: #030712 !important;
	border: 1px solid rgba(255, 255, 255, 0.1) !important;
	color: #ffffff !important;
	border-radius: 8px;
	padding: 8px 12px;
	transition: all 0.3s ease;
}

.order-card .form-select-sm:focus {
	border-color: #EF6F27 !important;
	box-shadow: 0 0 10px rgba(239, 111, 39, 0.2) !important;
}

/* Custom Neon Accent Status Badges Layout */
.status {
	padding: 6px 14px;
	border-radius: 50px;
	font-size: 0.75rem;
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 700;
	text-transform: uppercase;
	letter-spacing: 0.5px;
	display: inline-block;
}

.pending {
	background: rgba(234, 179, 8, 0.1);
	color: #eab308;
	border: 1px solid rgba(234, 179, 8, 0.2);
}

.delivered {
	background: rgba(34, 197, 94, 0.1);
	color: #22c55e;
	border: 1px solid rgba(34, 197, 94, 0.2);
}

.cancelled {
	background: rgba(239, 68, 68, 0.1);
	color: #ef4444;
	border: 1px solid rgba(239, 68, 68, 0.2);
}

/* Action button configurations */
.admin-action-btn {
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 600 !important;
	border-radius: 8px !important;
	transition: all 0.3s ease !important;
}

.admin-action-btn.update-primary {
	background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%) !important;
	border: none !important;
	color: white !important;
}

.admin-action-btn.update-primary:hover {
	box-shadow: 0 8px 20px rgba(239, 111, 39, 0.3);
}

.admin-action-btn.view-secondary {
	background: transparent !important;
	border: 1px solid rgba(255, 255, 255, 0.1) !important;
	color: #d1d5db !important;
}

.admin-action-btn.view-secondary:hover {
	background: rgba(255, 255, 255, 0.05) !important;
	border-color: #ffffff !important;
	color: #ffffff !important;
}

.alert-custom-info {
	background: #0f172a;
	border: 1px solid rgba(255, 255, 255, 0.05);
	color: #9ca3af;
	border-radius: 12px;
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

	<!-- Workspace Interface Area -->
	<div class="content animate__animated animate__fadeIn">
		<div class="mb-5">
			<span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Logistics Dashboard</span>
			<h2 class="text-gradient-alt">All Orders</h2>
		</div>

		<%
		List<Order> orders = (List<Order>) request.getAttribute("orders");
		if (orders != null && !orders.isEmpty()) {
			for (Order o : orders) {
		%>
		<!-- Individual Order Context Row Item -->
		<div class="card order-card mb-4 p-4">
			<div class="row align-items-center g-3">
				
				<!-- Meta Details -->
				<div class="col-md-4">
					<h5 class="fw-bold text-white mb-2">Order #<%=o.getId()%></h5>
					<div class="fs-5 fw-bold text-gradient mt-2">
						₹<%=o.getTotalAmount()%>
					</div>
				</div>

				<!-- Delivery Date & Status Badge Block -->
				<div class="col-md-4 text-md-center text-start">
					<div class="mb-2">
						<span class="status <%=o.getStatus().equalsIgnoreCase("Delivered") ? "delivered"
								: o.getStatus().equalsIgnoreCase("Cancelled") ? "cancelled" : "pending"%>">
							<i class="fa-solid fa-circle shadow-sm me-1" style="font-size: 7px; vertical-align: middle;"></i> <%=o.getStatus()%>
						</span>
					</div>
					<small class="text-white d-block mt-1">
						<i class="fa-regular fa-calendar-check me-2"></i><%=o.getOrderDate()%>
					</small>
				</div>

				<!-- Control Operations Actions Layer -->
				<div class="col-md-4">
					<form action="UpdateOrderStatusServlet" method="post" class="mb-2">
						<input type="hidden" name="orderId" value="<%=o.getId()%>">
						<div class="d-flex gap-2">
							<select name="status" class="form-select form-select-sm flex-grow-1">
								<option <%=o.getStatus().equals("Pending") ? "selected" : ""%>>Pending</option>
								<option <%=o.getStatus().equals("Preparing") ? "selected" : ""%>>Preparing</option>
								<option <%=o.getStatus().equals("Delivered") ? "selected" : ""%>>Delivered</option>
								<option <%=o.getStatus().equals("Cancelled") ? "selected" : ""%>>Cancelled</option>
							</select>
							<button class="btn btn-sm admin-action-btn update-primary px-3">Update</button>
						</div>
					</form>
					<a href="AdminOrderDetailsServlet?orderId=<%=o.getId()%>" class="btn btn-sm admin-action-btn view-secondary w-100 py-2">
						<i class="fa-solid fa-eye me-2"></i>View Items
					</a>
				</div>

			</div>
		</div>
		<%
			}
		} else {
		%>
		<div class="alert alert-custom-info p-4 text-center">
			<i class="fa-solid fa-receipt fs-2 mb-2 d-block opacity-50"></i>
			<h5>No active operations orders listed in queue execution profiles.</h5>
		</div>
		<%
		}
		%>
	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>