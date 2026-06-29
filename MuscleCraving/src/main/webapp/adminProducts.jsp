<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.musclecraving.model.Product"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Products - Muscle Cravings</title>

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
	padding: 16px;
	border-bottom: 1px solid rgba(255, 255, 255, 0.05);
	color: #e5e7eb;
}

.table-premium tbody tr:hover td {
	background-color: rgba(255, 255, 255, 0.02) !important;
	color: #ffffff;
}

/* Action button configurations */
.admin-action-btn {
	font-family: 'Space Grotesk', sans-serif;
	font-weight: 600 !important;
	border-radius: 8px !important;
	transition: all 0.3s ease !important;
	text-transform: uppercase;
	font-size: 0.75rem !important;
	letter-spacing: 0.5px;
}

.admin-action-btn.add-primary {
	background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%) !important;
	border: none !important;
	color: white !important;
}

.admin-action-btn.add-primary:hover {
	box-shadow: 0 8px 20px rgba(239, 111, 39, 0.3);
	transform: translateY(-2px);
}

.description-column {
	max-width: 220px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	color: #9ca3af !important;
}

.product-preview-thumb {
	object-fit: cover;
	border-radius: 8px;
	border: 1px solid rgba(255, 255, 255, 0.1);
	background-color: #030712;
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

		<div class="d-flex justify-content-between align-items-end mb-4">
			<div>
				<span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Inventory Profiles</span>
				<h2 class="text-gradient-alt m-0">Manage Products</h2>
			</div>
			<a href="addProduct.jsp" class="btn admin-action-btn add-primary rounded-pill px-4 py-25 shadow-sm">
				<i class="fa-solid fa-circle-plus me-2"></i>Add Product
			</a>
		</div>

		<!-- Table Module Panel Container -->
		<div class="premium-table-container mt-4">
			<table class="table table-premium">
				<thead>
					<tr>
						<th>Image</th>
						<th>Name</th>
						<th>Category</th>
						<th>Price</th>
						<th>Calories</th>
						<th>Protein</th>
						<th>Description</th>
						<th class="text-center" colspan="2">Actions</th>
					</tr>
				</thead>

				<tbody>
					<%
					List<Product> products = (List<Product>) request.getAttribute("products");

					if (products != null && !products.isEmpty()) {
						for (Product p : products) {
					%>

					<tr>
						<td>
							<%
							if (p.getImage() != null && !p.getImage().trim().isEmpty()) {
							%> 
								<img src="<%=request.getContextPath()%>/images/Background/<%=p.getImage()%>" width="60" height="60" class="product-preview-thumb" alt="Product thumbnail"> 
							<%
							} else {
							%> 
								<span class="text-muted small"><i class="fa-regular fa-image me-1"></i> None</span> 
							<%
							}
							%>
						</td>
						<td class="fw-semibold text-white"><%=p.getName()%></td>
						<td><span class="badge bg-secondary bg-opacity-25 text-light px-2.5 py-1.5 rounded-3 text-uppercase" style="font-size: 0.75rem;"><%=p.getCategory()%></span></td>
						<td class="price-text-highlight fw-bold">₹<%=p.getPrice()%></td>
						<td><i class="fa-solid fa-fire text-orange me-1.5 small"></i><%=p.getCalories()%></td>
						<td><i class="fa-solid fa-dumbbell text-warning me-1.5 small"></i><%=p.getProtein()%>g</td>
						<td class="description-column" title="<%=p.getDescription() != null ? p.getDescription() : ""%>">
							<%=p.getDescription() != null ? p.getDescription() : ""%>
						</td>

						<td class="text-center" style="width: 80px;">
							<a href="EditProductServlet?id=<%=p.getId()%>" class="btn btn-warning btn-sm px-3 rounded-3" style="font-size: 0.75rem; font-weight: 600;">
								<i class="fa-solid fa-pen-to-square me-1"></i>Edit
							</a>
						</td>

						<td class="text-center" style="width: 80px;">
							<form action="DeleteProductServlet" method="post" style="display: inline;" onsubmit="return confirm('Permanently delete this product profile from execution logs?')">
								<input type="hidden" name="id" value="<%=p.getId()%>">
								<button type="submit" class="btn btn-danger btn-sm px-3 rounded-3" style="font-size: 0.75rem; font-weight: 600;">
									<i class="fa-solid fa-trash-can me-1"></i>Delete
								</button>
							</form>
						</td>
					</tr>

					<%
						}
					} else {
					%>

					<tr>
						<td colspan="9" class="text-center text-muted py-5">
							<i class="fa-solid fa-boxes-stacked fs-2 mb-2 d-block opacity-40"></i>
							No active product tracking definitions found in database maps.
						</td>
					</tr>

					<%
					}
					%>
				</tbody>
			</table>
		</div>

	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>