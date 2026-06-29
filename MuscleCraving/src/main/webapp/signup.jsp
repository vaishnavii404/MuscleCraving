<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register - Muscle Cravings</title>
<!-- CSS Frameworks & Dynamic Animations Engine -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<script src="${pageContext.request.contextPath}/js/script.js"></script>

<style>
body {
    background: linear-gradient(rgba(3, 7, 18, 0.8), rgba(3, 7, 18, 0.85)),
        url('./images/illustrations/signup.png') no-repeat center center fixed;
    background-size: cover;
    min-height: 100vh;
    font-family: 'Plus Jakarta Sans', sans-serif;
}

.auth-container {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* Premium Dark Glassmorphism Card styling */
.transparent-card {
    background-color: rgba(15, 23, 42, 0.5) !important;
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    border: 1px solid rgba(255, 255, 255, 0.08) !important;
    border-radius: 24px !important;
    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
}

.signup-title {
    font-family: 'Space Grotesk', sans-serif;
    letter-spacing: -0.5px;
    background: linear-gradient(135deg, #ffffff 40%, #EF6F27 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.transparent-card .form-label {
    font-family: 'Space Grotesk', sans-serif;
    color: #d1d5db;
    font-weight: 600;
    font-size: 0.85rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    margin-bottom: 8px;
}

/* Glassmorphism Input Field Styles */
.transparent-card .form-control {
    background-color: rgba(3, 7, 18, 0.6) !important;
    border: 1px solid rgba(255, 255, 255, 0.1) !important;
    color: #ffffff !important;
    border-radius: 12px;
    padding: 12px 16px;
    transition: all 0.3s cubic-bezier(0.165, 0.84, 0.44, 1);
}

.transparent-card .form-control:focus {
    border-color: #EF6F27 !important;
    box-shadow: 0 0 15px rgba(239, 111, 39, 0.25) !important;
    outline: none;
}

/* Action Button Layout Overrides */
.signup-submit-btn {
    background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%) !important;
    color: #ffffff !important;
    font-weight: 700 !important;
    font-family: 'Space Grotesk', sans-serif !important;
    letter-spacing: 1px;
    text-transform: uppercase;
    border: none !important;
    border-radius: 50px !important;
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275) !important;
    box-shadow: 0 8px 25px rgba(239, 111, 39, 0.2);
}

.signup-submit-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 30px rgba(239, 111, 39, 0.4);
}

.signup-submit-btn:active {
    transform: scale(0.97);
}

.login-redirect-link {
    color: #EF6F27 !important;
    font-weight: 600;
    transition: all 0.2s ease;
}

.login-redirect-link:hover {
    color: #ff8543 !important;
    text-decoration: underline !important;
}
</style>
</head>
<body>

<div class="container auth-container">
    <div class="col-11 col-sm-8 col-md-5 col-lg-4 animate__animated animate__fadeInUp">
        <div class="card p-3 p-md-4 transparent-card">
            <div class="card-body">
                
                <!-- Title Frame Identity -->
                <div class="text-center mb-4">
                    <h3 class="signup-title mb-1 fw-extrabold fs-2">CREATE ACCOUNT</h3>
                    <p class="text-muted small">Initialize your fuel optimization profile</p>
                </div>

                <!-- Registration Endpoint Action Form -->
                <form action="register" method="post">
                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" class="form-control" name="username" placeholder="Choose a username" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-control" name="email" placeholder="name@domain.com" required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Password</label>
                        <input type="password" class="form-control" name="password" placeholder="Create a strong password" required>
                    </div>

                    <button type="submit" class="btn signup-submit-btn w-100 py-3 mt-2">
                        Register <i class="fa-solid fa-user-plus ms-2 small"></i>
                    </button>
                </form>

                <!-- Navigation Route Link back to Login View -->
                <div class="text-center mt-4">
                    <small class="text-light">Already have an account? 
                        <a href="login.jsp" class="login-redirect-link text-decoration-none">Login here</a>
                    </small>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>