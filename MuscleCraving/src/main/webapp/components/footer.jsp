<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
/* Footer Theme Mapping Container */
.custom-footer-section {
    background-color: #090d16;
    border-top: 1px solid rgba(255, 255, 255, 0.05);
    color: #f3f4f6;
    padding: 80px 0 40px 0;
}

.footer-logo {
    max-height: 150px;
    width: auto;
    object-fit: contain;
    margin-bottom: 1.5rem;
}

.footer-heading {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 1.5rem;
    font-weight: 700;
    letter-spacing: -0.5px;
    background: linear-gradient(135deg, #ffffff 50%, #EF6F27 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

/* Footer Global Interactive Anchors */
.footer-link {
    color: #9ca3af !important;
    font-size: 0.95rem;
    transition: all 0.25s ease;
    text-decoration: none;
}

.footer-link:hover {
    color: #EF6F27 !important;
    transform: translateX(4px);
}

.footer-text-muted {
    color: #6b7280;
    font-size: 0.85rem;
}

.footer-accent-title {
    color: #ffffff !important;
    font-family: 'Space Grotesk', sans-serif;
    font-weight: 600;
    position: relative;
}

.footer-accent-title::after {
    content: '';
    display: block;
    width: 30px;
    height: 2px;
    background: #EF6F27;
    margin-top: 8px;
    border-radius: 2px;
}

.footer-address {
    color: #9ca3af;
    font-style: normal;
    font-size: 0.95rem;
}
</style>

<section class="container-fluid custom-footer-section mt-5">
    <footer class="container">
        <div class="row g-5 row-cols-1 row-cols-md-3">

            <!-- Branding / Logo Block -->
            <div class="d-flex flex-column align-items-md-start align-items-center text-center text-md-start">
                <a href="index.jsp">
                    <img src="${pageContext.request.contextPath}/images/illustrations/logo.png" class="footer-logo" alt="logo">
                </a>
                <p class="footer-text-muted mt-2 pe-md-4">
                    Premium formulation of performance dishes made for gym culture and active lifters.
                </p>
            </div>
            
            <!-- Quick Links / Meta Info -->
            <div class="text-center text-md-start">
                <h3 class="footer-heading mb-3">Musclecraving</h3>
                <a href="about.jsp" class="d-block mb-2 footer-link">Healthy food delivery</a>
                <address class="footer-address mb-3"><i class="bi bi-geo-alt-fill text-orange me-2"></i>Pune, India</address>
                <span class="d-block footer-text-muted mt-4">&copy; 2026 Musclecraving. ALL RIGHTS RESERVED.</span>
            </div>
            
            <!-- Contact Actions Layout -->
            <div class="text-center text-md-start">
                <h3 class="footer-accent-title mb-4 fs-5">Contact Us</h3>
                
                <a href="tel:9552232373" class="d-block mb-2 footer-link">
                    <i class="bi bi-telephone me-2 text-warning"></i> +91 9552232373
                </a>

                <a href="mailto:vzagadepvt17@gmail.com" class="d-block footer-link">
                    <i class="bi bi-envelope me-2 text-warning"></i> vzagadepvt17@gmail.com
                </a>
            </div>

        </div>
    </footer>
</section>