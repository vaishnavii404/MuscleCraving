<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.musclecraving.model.OrderItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Order Details - Muscle Cravings</title>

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

/* Premium Interactive Data Console Table Wrapper */
.premium-table-container {
	background: #0f172a;
	border: 1px solid rgba(255, 255, 255, 0.05);
	border-radius: 16px;
	overflow: hidden;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
}

.table-premium {
	margin-bottom: 0;
	color: #f3f4f6 !important;
	vertical-align: middle;
}

.table-premium th {
	background-color: #1e293b !important;
	font-family: 'Space Grotesk', sans-serif;
	color: #9ca3af !important;
	text-transform: uppercase;
	font-size: 0.85rem;
	letter-spacing: 1px;
	padding: 16px;
	border: none;
}

.table-premium td {
	background-color: transparent !important;
	padding: 18px 16px;
	border-bottom: 1px solid rgba(255, 255, 255, 0.05);
	color: #e5e7eb;
}

.table-premium tbody tr:hover td {
	background-color: rgba(255, 255, 255, 0.02) !important;
	color: #ffffff;
}

.table-premium tfoot th, .table-premium tfoot td {
	background-color: #111827 !important;
	padding: 20px 16px;
	border: none;
	color: #ffffff;
	font-family: 'Space Grotesk', sans-serif;
}

/* Custom Back Navigation Action Anchor */
.back-action-btn {
	background: transparent;
	border: 1px solid rgba(255, 255, 255, 0.1);
	color: #9ca3af;
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 600;
	font-size: 0.9rem;
	transition: all 0.3s ease;
}

.back-action-btn:hover {
	background: rgba(255, 255, 255, 0.05);
	border-color: #ffffff;
	color: #ffffff;
	transform: translateX(-2px);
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
		
		<div class="mb-4">
			<span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Order Management</span>
			<h2 class="text-gradient-alt mb-3">
				Order #<%=request.getAttribute("orderId")%> Items
			</h2>
			
			<a href="AdminOrdersServlet" class="btn back-action-btn rounded-pill px-4 py-2 mt-2">
				<i class="fa-solid fa-arrow-left me-2"></i> Back to Orders
			</a>
		</div>

		<!-- Table Module Panel Container -->
		<div class="premium-table-container mt-4">
			<table class="table table-premium">
				<thead>
					<tr>
						<th>Item Name</th>
						<th>Price</th>
						<th class="text-center">Quantity</th>
						<th>Subtotal</th>
					</tr>
				</thead>

				<tbody>
				<%
				List<OrderItem> items = (List<OrderItem>) request.getAttribute("items");
				int grandTotal = 0;

				if (items != null && !items.isEmpty()) {
					for (OrderItem item : items) {
						int subtotal = item.getPrice() * item.getQuantity();
						grandTotal += subtotal;
				%>
					<tr>
						<td class="fw-semibold"><%=item.getItemName()%></td>
						<td class="text-highlight">₹<%=item.getPrice()%></td>
						<td class="text-center fw-bold text-info"><%=item.getQuantity()%></td>
						<td class="price-text-highlight fw-bold">₹<%=subtotal%></td>
					</tr>
				<%
					}
				} else {
				%>
					<tr>
						<td colspan="4" class="text-center text-muted py-5">
							<i class="fa-solid fa-circle-question fs-3 mb-2 d-block opacity-40"></i>
							No itemized mappings documented under this sequence identifier.
						</td>
					</tr>
				<%
				}
				%>
				</tbody>

				<tfoot>
					<tr>
						<th colspan="3" class="text-end fs-5">Grand Total:</th>
						<td class="price-text-highlight fw-extrabold fs-5">₹<%=grandTotal%></td>
					</tr>
				</tfoot>
			</table>
		</div>
		
	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>