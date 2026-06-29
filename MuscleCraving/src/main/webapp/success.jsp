<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Confirmed - Muscle Cravings</title>

<!-- CSS Dependencies & Animation Engines -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<script src="${pageContext.request.contextPath}/js/script.js"></script>

<style>
/* Success Screen Aesthetic Customizations */
body {
    background-color: #030712;
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

.success-wrapper {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.success-premium-card {
    background: #0f172a;
    border: 1px solid rgba(255, 255, 255, 0.05);
    border-radius: 24px;
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
    max-width: 550px;
    width: 100%;
}

/* Glowing Pulse Checkmark Circle */
.success-icon-circle {
    width: 90px;
    height: 90px;
    background: rgba(239, 111, 39, 0.1);
    border: 2px solid #EF6F27;
    color: #EF6F27;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 2.5rem;
    margin: 0 auto 1.5rem auto;
    box-shadow: 0 0 25px rgba(239, 111, 39, 0.2);
    animation: pulseGlow 2s infinite;
}

@keyframes pulseGlow {
    0% { box-shadow: 0 0 0 0 rgba(239, 111, 39, 0.4); }
    70% { box-shadow: 0 0 0 15px rgba(239, 111, 39, 0); }
    100% { box-shadow: 0 0 0 0 rgba(239, 111, 39, 0); }
}

.success-heading {
    font-family: 'Space Grotesk', sans-serif;
    font-weight: 800;
    letter-spacing: -0.5px;
}

.success-btn {
    background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%) !important;
    color: #ffffff !important;
    font-weight: 700 !important;
    font-family: 'Space Grotesk', sans-serif !important;
    letter-spacing: 1px;
    text-transform: uppercase;
    border: none !important;
    border-radius: 50px !important;
    padding: 14px 32px !important;
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275) !important;
    box-shadow: 0 8px 25px rgba(239, 111, 39, 0.2);
}

.success-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 30px rgba(239, 111, 39, 0.4);
}

.success-btn:active {
    transform: scale(0.97);
}
</style>
</head>
<body>

<%@ include file="components/header.jsp" %>

<main class="success-wrapper">
    <div class="container d-flex justify-content-center">
        
        <!-- Premium Centralized Success Display Card -->
        <div class="success-premium-card p-5 text-center animate__animated animate__zoomIn">
            
            <div class="success-icon-circle animate__animated animate__bounceIn animate__delay-1s">
                <i class="fa-solid fa-circle-check"></i>
            </div>

            <h2 class="success-heading text-gradient mb-3 fs-2">ORDER PLACED SUCCESSFULLY!</h2>
            
            <p class="fs-6 px-3 mb-4">
                Thank you for ordering from Muscle Cravings. Your targeted performance meal assignment has been successfully received and dispatched to our kitchen queue.
            </p>

            <div class="pt-2">
                <a href="index.jsp" class="btn success-btn">
                    Continue Ordering <i class="fa-solid fa-arrow-right ms-2 small"></i>
                </a>
            </div>
            
        </div>

    </div>
</main>

<%@ include file="components/footer.jsp" %>

<!-- JS Dependencies -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>