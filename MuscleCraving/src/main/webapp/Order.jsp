<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.musclecraving.model.Address"%>
<%@ page import="com.musclecraving.model.Cart"%>
<%@ page import="com.musclecraving.model.Product"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Checkout - Muscle Cravings</title>

<!-- CSS Dependencies & Animation Engines -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
<link rel="stylesheet" href="https://unpkg.com/aos@2.3.1/dist/aos.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

<style>
/* Checkout Page Specific Styles */
.checkout-title {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 2.5rem;
    letter-spacing: -0.5px;
}

.premium-checkout-card {
    background: #0f172a !important;
    border: 1px solid rgba(255, 255, 255, 0.05) !important;
    border-radius: 20px !important;
    overflow: hidden;
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
}

.premium-card-header {
    background: #1e293b !important;
    border-bottom: 1px solid rgba(255, 255, 255, 0.05) !important;
    font-family: 'Space Grotesk', sans-serif;
    text-transform: uppercase;
    font-size: 0.9rem;
    letter-spacing: 1px;
    font-weight: 700;
    padding: 16px 24px !important;
    color: #ffffff !important;
}

.checkout-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 16px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
    padding: 20px 0;
}

.checkout-item:last-child {
    border-bottom: none;
}

/* Operational Layout Alignments */
.qty-box {
    display: flex;
    align-items: center;
    justify-content: flex-start;
    background: #030712;
    border: 1px solid rgba(255, 255, 255, 0.1);
    border-radius: 50px;
    padding: 2px 4px;
}

.qty-btn {
    width: 28px;
    height: 28px;
    border-radius: 50% !important;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 0.8rem;
    border: none;
    transition: all 0.2s ease;
}

.qty {
    min-width: 28px;
    text-align: center;
    font-weight: 700;
    color: #ffffff;
}

/* Glassmorphism Inputs Override */
.premium-checkout-card .form-control {
    background-color: #030712 !important;
    border: 1px solid rgba(255, 255, 255, 0.1) !important;
    color: #ffffff !important;
    border-radius: 12px;
    padding: 12px 16px;
    transition: all 0.3s ease;
}

.premium-checkout-card .form-control:focus {
    border-color: #EF6F27 !important;
    box-shadow: 0 0 15px rgba(239, 111, 39, 0.25) !important;
}

.premium-checkout-card .form-label {
    font-family: 'Space Grotesk', sans-serif;
    color: #d1d5db;
    font-weight: 600;
    font-size: 0.9rem;
}

/* Radio customization adjustment */
.form-check-input {
    background-color: #030712;
    border-color: rgba(255, 255, 255, 0.2);
}
.form-check-input:checked {
    background-color: #EF6F27;
    border-color: #EF6F27;
}

/* Sticky Summary System Configuration */
.summary-sticky-box {
    position: sticky;
    top: 110px;
}

.price-summary-text {
    color: #9ca3af;
}

.place-order-btn {
    background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%) !important;
    color: #ffffff !important;
    font-weight: 700 !important;
    font-family: 'Space Grotesk', sans-serif !important;
    letter-spacing: 1px;
    text-transform: uppercase;
    border: none !important;
    border-radius: 50px !important;
    padding: 14px 24px !important;
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275) !important;
    box-shadow: 0 8px 25px rgba(239, 111, 39, 0.2);
}

.place-order-btn:hover:not([disabled]) {
    transform: translateY(-3px);
    box-shadow: 0 15px 30px rgba(239, 111, 39, 0.4);
}

.place-order-btn:disabled {
    background: #374151 !important;
    color: #9ca3af !important;
    box-shadow: none;
    cursor: not-allowed;
}
</style>
</head>

<body>

<%@ include file="components/header.jsp"%>

<%
List<Cart> cartList = (List<Cart>) request.getAttribute("cartList");
Map<Integer, Product> productMap = (Map<Integer, Product>) request.getAttribute("productMap");
Address address = (Address) request.getAttribute("address");

int subtotal = request.getAttribute("subtotal") != null ? (Integer) request.getAttribute("subtotal") : 0;
int delivery = request.getAttribute("delivery") != null ? (Integer) request.getAttribute("delivery") : 0;
int total = request.getAttribute("total") != null ? (Integer) request.getAttribute("total") : 0;
%>

<div class="container my-5 overflow-hidden">
    <div class="text-center mb-5 animate__animated animate__fadeInDown">
        <span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Final Verification</span>
        <h2 class="checkout-title fw-extrabold text-gradient">CHECKOUT</h2>
    </div>

    <div class="row g-4">

        <!-- Left Column: Order details and Address Inputs -->
        <div class="col-lg-8" data-aos="fade-right" data-aos-duration="1000">

            <!-- Your Order Card -->
            <div class="card premium-checkout-card mb-4">
                <div class="card-header premium-card-header"><i class="fa-solid fa-basket-shopping me-2 text-orange"></i>Your Order</div>
                <div class="card-body p-4">

                    <%
                    if (cartList != null && !cartList.isEmpty()) {
                        for (Cart cart : cartList) {
                            Product product = productMap.get(cart.getProductId());

                            if (product == null) {
                                continue;
                            }

                            int price = (int) Math.round(product.getPrice());
                            int itemTotal = price * cart.getQuantity();
                    %>

                    <div class="checkout-item animate__animated animate__fadeIn">
                        <div class="d-flex flex-column gap-1">
                            <h6 class="mb-1 fw-bold text-white fs-5"><%=product.getName()%></h6>
                            <small class="text-white">Rate: ₹<%=price%> each</small>

                            <div class="d-flex align-items-center gap-3 mt-2">
                                <div class="qty-box">
                                    <button type="button"
                                            class="btn btn-dark cart-qty-btn bg-danger text-white qty-btn"
                                            onclick="decreaseCheckoutQty(<%=cart.getProductId()%>)">
                                        -
                                    </button>

                                    <span class="qty"><%=cart.getQuantity()%></span>

                                    <button type="button"
                                            class="btn btn-dark cart-qty-btn bg-success text-white qty-btn"
                                            onclick="increaseCheckoutQty(<%=cart.getProductId()%>)">
                                        +
                                    </button>
                                </div>

                                <button type="button"
                                        class="btn btn-sm btn-outline-danger rounded-pill px-3"
                                        style="font-size: 0.8rem;"
                                        onclick="removeCartItem(<%=cart.getId()%>)">
                                    <i class="fa-solid fa-trash-can me-1"></i> Remove
                                </button>
                            </div>
                        </div>

                        <div class="price-text-highlight fw-bold fs-5 text-white">
                            ₹<%=itemTotal%>
                        </div>
                    </div>

                    <%
                        }
                    } else {
                    %>

                    <div class="text-center text-white py-4">
                        <i class="fa-solid fa-box-open fs-2 mb-2 opacity-50"></i>
                        <p class="mb-0">Your cart sequence contains no entries.</p>
                    </div>

                    <%
                    }
                    %>

                </div>
            </div>

            <!-- Delivery Details Card -->
            <div class="card premium-checkout-card mb-4">
                <div class="card-header premium-card-header"><i class="fa-solid fa-truck-ramp-box me-2 text-orange"></i>Delivery Details</div>
                <div class="card-body p-4 p-md-5">

                    <form id="orderForm" action="${pageContext.request.contextPath}/AddressServlet" method="post">

                        <div class="row g-4">

                            <div class="col-md-6">
                                <label class="form-label">Full Name*</label>
                                <input type="text" id="fullName" name="fullName"
                                       class="form-control" placeholder="E.g. John Doe"
                                       value="<%=address != null ? address.getFullName() : ""%>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Mobile Number*</label>
                                <input type="text" id="mobile" name="mobile"
                                       class="form-control" placeholder="E.g. 9876543210"
                                       value="<%=address != null ? address.getMobile() : ""%>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Flat / House No*</label>
                                <input type="text" id="house" name="house"
                                       class="form-control" placeholder="E.g. Flat 402, B-Wing"
                                       value="<%=address != null ? address.getHouse() : ""%>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Area / Street*</label>
                                <input type="text" id="street" name="street"
                                       class="form-control" placeholder="E.g. J.M. Road, Shivajinagar"
                                       value="<%=address != null ? address.getStreet() : ""%>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">City*</label>
                                <input type="text" id="city" name="city"
                                       class="form-control" placeholder="E.g. Pune"
                                       value="<%=address != null ? address.getCity() : ""%>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Pincode*</label>
                                <input type="text" id="pincode" name="pincode"
                                       class="form-control" placeholder="E.g. 411001"
                                       value="<%=address != null ? address.getPincode() : ""%>" required>
                            </div>

                            <div class="col-12">
                                <label class="form-label">Landmark (Optional)</label>
                                <input type="text" id="landmark" name="landmark"
                                       class="form-control" placeholder="E.g. Near Symbiosis College"
                                       value="<%=address != null ? address.getLandmark() : ""%>">
                            </div>

                            <div class="col-12 mt-4">
                                <label class="form-label d-block mb-2">Payment Method</label>
                                <div class="form-check p-3 rounded-3" style="background: #030712; border: 1px solid rgba(255, 255, 255, 0.05);">
                                    <input class="form-check-input ms-0 me-3" type="radio"
                                           name="paymentMethod"
                                           value="Cash on Delivery" checked>
                                    <label class="form-check-label text-white fw-semibold">
                                        <i class="fa-solid fa-hand-holding-dollar text-warning me-2"></i>Cash on Delivery
                                    </label>
                                </div>
                            </div>

                        </div>

                    </form>

                </div>
            </div>

        </div>

        <!-- Right Column: Sticky Summary Box -->
        <div class="col-lg-4" data-aos="fade-left" data-aos-duration="1000">
            <div class="summary-sticky-box">

                <div class="card premium-checkout-card mb-4" style="background: linear-gradient(145deg, #0f172a 0%, #1e1b4b 100%) !important;">
                    <div class="card-header premium-card-header text-white"><i class="fa-solid fa-receipt text-orange me-2"></i>Price Summary</div>
                    <div class="card-body p-4">

                        <div class="d-flex justify-content-between mb-3">
                            <span class="price-summary-text">Items Total</span>
                            <span class="text-white fw-semibold">₹<%=subtotal%></span>
                        </div>

                        <div class="d-flex justify-content-between mb-3">
                            <span class="price-summary-text">Delivery Fee</span>
                            <% if(delivery == 0) { %>
                                <span class="text-success fw-bold">FREE</span>
                            <% } else { %>
                                <span class="text-white fw-semibold">₹<%=delivery%></span>
                            <% } %>
                        </div>

                        <hr class="border-secondary opacity-25 my-4">

                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="fw-bold text-white fs-5">Total Cost</span>
                            <span class="price-text-highlight fw-extrabold fs-4 text-white">₹<%=total%></span>
                        </div>

                    </div>
                </div>

                <button type="submit"
                        form="orderForm"
                        class="btn place-order-btn w-100 btn-lg py-3"
                        <%=subtotal <= 0 ? "disabled" : ""%>>
                    Place Order <i class="fa-solid fa-circle-check ms-2"></i>
                </button>

            </div>
        </div>

    </div>
</div>

<%@ include file="components/footer.jsp"%>

<!-- JS Framework Implementations -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>
    AOS.init({
        once: true,
        mirror: false
    });
</script>

<!-- Asynchronous Request Layer -->
<script>
const contextPath = "${pageContext.request.contextPath}";

function increaseCheckoutQty(productId) {
    sendCartRequest("add", productId, 1);
}

function decreaseCheckoutQty(productId) {
    sendCartRequest("decrease", productId, 1);
}

function removeCartItem(cartId) {
    const params = new URLSearchParams();
    params.append("action", "remove");
    params.append("id", cartId);

    fetch(contextPath + "/CartServlet", {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body: params.toString()
    }).then(function() {
        window.location.href = contextPath + "/OrderServlet";
    });
}

function sendCartRequest(action, productId, quantity) {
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
    }).then(function() {
        window.location.href = contextPath + "/OrderServlet";
    });
}
</script>

</body>
</html>