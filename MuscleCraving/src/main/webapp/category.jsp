<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.musclecraving.model.Product"%>
<%@ page import="java.util.Map"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Category Products - Muscle Cravings</title>

<!-- CSS Frameworks & Dynamic Animations Engine -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
<link rel="stylesheet" href="https://unpkg.com/aos@2.3.1/dist/aos.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<script src="${pageContext.request.contextPath}/js/script.js"></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

<style>
/* Category Products Theme Specific Styles */
.category-heading-title {
	font-family: 'Space Grotesk', sans-serif;
	font-size: 2.5rem;
	letter-spacing: -0.5px;
}

.product-premium-card {
	background-color: #0f172a !important;
	border: 1px solid rgba(255, 255, 255, 0.05) !important;
	border-radius: 16px !important;
	overflow: hidden;
	transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1) !important;
}

.product-premium-card:hover {
	transform: translateY(-8px);
	border-color: rgba(239, 111, 39, 0.4) !important;
	box-shadow: 0 20px 40px rgba(239, 111, 39, 0.12);
}

.product-img-container {
	overflow: hidden;
	position: relative;
	background: #030712;
}

.product-img {
	width: 100%;
	height: 230px;
	object-fit: cover;
	transition: transform 0.5s ease;
}

.product-premium-card:hover .product-img {
	transform: scale(1.05);
}

.product-description-text {
	color: #9ca3af;
	font-size: 0.9rem;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
	height: 40px;
}

/* Macro Badge Styles */
.macro-badge {
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid rgba(255, 255, 255, 0.08);
	color: #d1d5db;
	font-size: 0.8rem;
	border-radius: 8px;
	padding: 6px 12px;
	display: inline-flex;
	align-items: center;
}

.macro-badge strong {
	color: #ffffff;
}

.price-text-highlight {
	font-family: 'Space Grotesk', sans-serif;
	font-size: 1.4rem;
	color: #EF6F27;
}

/* Operational Interfacing Element Overrides */
.quantity-box {
	display: flex;
	align-items: center;
	justify-content: space-between;
	background: #030712;
	border: 1px solid rgba(255, 255, 255, 0.1);
	border-radius: 50px;
	padding: 4px;
}

.qty-btn {
	width: 36px;
	height: 36px;
	border-radius: 50% !important;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: bold;
	transition: all 0.2s ease;
	border: none;
}

.qty {
	color: #ffffff;
	font-weight: 700;
	font-size: 1rem;
}

/* Overriding Bootstrap Context Action Layout Buttons to match Style Guide */
.theme-btn-action {
	font-weight: 600 !important;
	border-radius: 50px !important;
	padding: 10px 20px !important;
	transition: all 0.3s ease !important;
}

.theme-btn-action.add-primary {
	background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%) !important;
	border: none !important;
	color: white !important;
}

.theme-btn-action.add-primary:hover {
	box-shadow: 0 8px 20px rgba(239, 111, 39, 0.3);
	transform: translateY(-2px);
}

.theme-btn-action.cart-secondary {
	background: transparent !important;
	border: 2px solid rgba(255, 255, 255, 0.1) !important;
	color: #d1d5db !important;
}

.theme-btn-action.cart-secondary:hover {
	border-color: #ffffff !important;
	color: #ffffff !important;
	background: rgba(255, 255, 255, 0.05) !important;
}
</style>
</head>

<body>

	<jsp:include page="/components/header.jsp" />

	<div class="container mt-5 mb-5 overflow-hidden">

		<div class="text-center mb-5 animate__animated animate__fadeInDown">
			<span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Fuel Selection</span>
			<h2 class="category-heading-title fw-extrabold text-gradient">
				<%=request.getAttribute("category") != null ? request.getAttribute("category") : "ALL PRODUCTS"%>
			</h2>
		</div>

		<div class="row g-4">

			<%
			List<Product> products = (List<Product>) request.getAttribute("products");
			Map<Integer, Integer> cartQtyMap = (Map<Integer, Integer>) request.getAttribute("cartQtyMap");

			if (products != null && !products.isEmpty()) {
				int delay = 100;
				for (Product p : products) {
					int cartQty = 0;
					if (cartQtyMap != null && cartQtyMap.containsKey(p.getId())) {
						cartQty = cartQtyMap.get(p.getId());
					}
			%>

			<div class="col-10 col-sm-6 col-md-4 col-lg-3 mx-auto" data-aos="fade-up" data-aos-delay="<%=delay%>">
				<div class="card product-premium-card h-100">

					<div class="product-img-container">
						<img src="<%=request.getContextPath()%>/images/Background/<%=p.getImage()%>"
							class="product-img" alt="<%=p.getName()%>">
					</div>

					<div class="card-body d-flex flex-column justify-content-between p-4">
						<div>
							<h5 class="card-title fw-bold text-white mb-2"><%=p.getName()%></h5>
	
							<p class="product-description-text mb-3">
								<%=p.getDescription() != null ? p.getDescription() : "No macro insights documented."%>
							</p>
	
							<!-- Structured Nutrition Badges Layout -->
							<div class="d-flex flex-wrap gap-2 mb-3">
								<span class="macro-badge">
									<i class="fa-solid fa-fire text-orange me-2"></i>Cals:&nbsp;<strong><%=p.getCalories()%></strong>
								</span>
								<span class="macro-badge">
									<i class="fa-solid fa-dumbbell text-warning me-2"></i>Protein:&nbsp;<strong><%=p.getProtein()%>g</strong>
								</span>
							</div>
						</div>

						<div>
							<div class="d-flex align-items-center justify-content-between mt-2 mb-3">
								<span class="text-white small fw-semibold">Price per unit</span>
								<h6 class="price-text-highlight fw-bold m-0">
									₹<%=p.getPrice()%>
								</h6>
							</div>
	
							<div class="mt-2 d-flex flex-column gap-2">
								<!-- Add Button Option -->
								<button type="button"
									class="btn theme-btn-action add-primary btn-sm w-100 add-btn <%=cartQty > 0 ? "d-none" : ""%>"
									onclick="addToCart(this, <%=p.getId()%>)">
									<i class="fa-solid fa-plus me-2"></i>Add to Cart
								</button>
	
								<!-- Operations Quantity Box Option -->
								<div class="quantity-box <%=cartQty > 0 ? "" : "d-none"%>">
									<button type="button" class="btn btn-dark btn-sm qty-btn bg-danger text-white"
										onclick="decreaseQty(this, <%=p.getId()%>)">
										<i class="fa-solid fa-minus"></i>
									</button>
									<span class="qty"><%=cartQty > 0 ? cartQty : 1%></span>
									<button type="button" class="btn btn-dark btn-sm qty-btn bg-success text-white"
										onclick="increaseQty(this, <%=p.getId()%>)">
										<i class="fa-solid fa-plus"></i>
									</button>
								</div>
	
								<!-- Navigation Shortcut Route Anchor -->
								<button type="button" class="btn theme-btn-action cart-secondary btn-sm w-100"
									onclick="window.location.href='<%=request.getContextPath()%>/OrderServlet'">
									<i class="fa-solid fa-basket-shopping me-2"></i>Go To Cart
								</button>
							</div>
						</div>

					</div>
				</div>
			</div>

			<%
					delay += 50; // Staggers animation cascade
				}
			} else {
			%>

			<div class="text-center text-muted py-5" data-aos="fade-up">
				<div class="mb-3"><i class="fa-solid fa-ban fs-1 text-secondary opacity-50"></i></div>
				<h5>No customized fuel options listed under this category yet.</h5>
			</div>

			<%
			}
			%>

		</div>
	</div>

	<jsp:include page="/components/footer.jsp" />

	<!-- JS Dependencies -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
	<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
	<script>
		AOS.init({
			once: true,
			mirror: false
		});
	</script>

	<!-- Operational Script Mappings Layer -->
	<script>
	const contextPath = "${pageContext.request.contextPath}";

	function addToCart(button, productId) {
	    sendCartRequest("add", productId, 1, function() {
	        button.classList.add("d-none");

	        const qtyBox = button.parentElement.querySelector(".quantity-box");
	        const qtySpan = qtyBox.querySelector(".qty");

	        qtySpan.innerText = "1";
	        qtyBox.classList.remove("d-none");
	    });
	}

	function increaseQty(button, productId) {
	    sendCartRequest("add", productId, 1, function() {
	        const qtySpan = button.parentElement.querySelector(".qty");
	        let qty = parseInt(qtySpan.innerText, 10);
	        qtySpan.innerText = qty + 1;
	    });
	}

	function decreaseQty(button, productId) {
	    const qtyBox = button.parentElement;
	    const qtySpan = qtyBox.querySelector(".qty");
	    const addBtn = qtyBox.parentElement.querySelector(".add-btn");

	    let qty = parseInt(qtySpan.innerText, 10);

	    sendCartRequest("decrease", productId, 1, function() {
	        if (qty > 1) {
	            qtySpan.innerText = qty - 1;
	        } else {
	            qtySpan.innerText = "1";
	            qtyBox.classList.add("d-none");
	            addBtn.classList.remove("d-none");
	        }
	    });
	}

	function placeOrder(button, productId) {
	    const wrapper = button.parentElement;
	    const qtyBox = wrapper.querySelector(".quantity-box");

	    if (qtyBox.classList.contains("d-none")) {
	        sendCartRequest("add", productId, 1, function() {
	            window.location.href = contextPath + "/OrderServlet";
	        });
	    } else {
	        window.location.href = contextPath + "/OrderServlet";
	    }
	}

	function sendCartRequest(action, productId, quantity, successCallback) {
	    const params = new URLSearchParams();
	    params.append("action", action);
	    params.append("productId", productId);
	    params.append("quantity", quantity);

	    fetch(contextPath + "/CartServlet", {
	        method: "POST",
	        headers: {
	            "Content-Type": "application/x-www-form-urlencoded"
	        },
	        body: params.toString()
	    })
	    .then(function(response) {
	        if (response.redirected) {
	            window.location.href = response.url;
	            return;
	        }

	        if (!response.ok) {
	            alert("Cart update failed");
	            return;
	        }

	        successCallback();
	    })
	    .catch(function() {
	        alert("Cart update failed");
	    });
	}
	</script>

</body>
</html>