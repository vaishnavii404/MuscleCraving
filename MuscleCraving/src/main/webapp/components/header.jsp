<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
/* Modern Glassmorphism Header Setup */
.header-wrapper {
    background: rgba(3, 7, 18, 0.85);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
    position: sticky;
    top: 0;
    z-index: 1000;
    transition: all 0.3s ease;
}

/* Fix Logo layout inside the header container */
.header-logo {
    max-height: 100px;
    width: auto;
    object-fit: contain;
    transition: transform 0.3s ease;
}

.header-logo:hover {
    transform: scale(1.05);
}

/* Nav Links Design Layout */
.nav-link-custom {
    font-family: 'Space Grotesk', sans-serif;
    font-weight: 500;
    font-size: 1rem;
    color: #9ca3af !important;
    position: relative;
    padding: 0.5rem 0;
    transition: color 0.3s ease;
}

.nav-link-custom:hover {
    color: #EF6F27 !important;
}

/* Premium Animated Underline Effect */
.nav-link-custom::after {
    content: '';
    position: absolute;
    width: 0;
    height: 2px;
    bottom: 0;
    left: 0;
    background: linear-gradient(90deg, #EF6F27, #ff3e3e);
    transition: width 0.3s ease;
}

.nav-link-custom:hover::after {
    width: 100%;
}

/* Cart Icon Premium Accent Styling */
.header .cart-icon {
    color: #f3f4f6 !important;
    background: rgba(239, 111, 39, 0.1);
    padding: 8px 12px;
    border-radius: 50%;
    border: 1px solid rgba(239, 111, 39, 0.2);
    transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    display: inline-flex;
    align-items: center;
    justify-content: center;
}

.header .cart-icon:hover {
    background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%);
    color: #ffffff !important;
    transform: translateY(-2px) scale(1.05);
    box-shadow: 0 8px 20px rgba(239, 111, 39, 0.3);
}
</style>

<header class="header-wrapper header">
    <section class="container py-3">
        <section class="d-flex justify-content-between align-items-center">

            <!-- Logo Area -->
            <div>
                <a href="index.jsp" class="d-block"> 
                    <img src="${pageContext.request.contextPath}/images/illustrations/logo.png" class="header-logo" alt="logo">
                </a>
            </div>

            <!-- Navigation Bar links Mapping -->
            <nav class="navigation">
                <ul class="d-flex gap-4 align-items-center list-unstyled m-0">
                    <li><a href="index.jsp" class="nav-link-custom">Home</a></li>
                    <li><a href="about.jsp" class="nav-link-custom">About Us</a></li>
                    <li><a href="Menu.jsp" class="nav-link-custom">Menu</a></li>
                    <li><a href="contact.jsp" class="nav-link-custom">Contact Us</a></li>
                    <li class="ms-2">
                        <a href="OrderServlet" class="cart-icon">
                            <i class="bi bi-cart3 fs-5"></i>
                        </a>
                    </li>
                </ul>
            </nav>

        </section>
    </section>
</header>