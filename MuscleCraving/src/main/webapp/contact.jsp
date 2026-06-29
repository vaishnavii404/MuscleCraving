<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Muscle Cravings</title>

    <!-- CSS Dependencies -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Animation Engines -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://unpkg.com/aos@2.3.1/dist/aos.css">
    
    <link rel="stylesheet" href="css/style.css">
    <script src="${pageContext.request.contextPath}/js/script.js"></script>

    <style>
        /* Contact Form Layout Aesthetic Customizations */
        .contact-title-section {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 2.8rem;
            letter-spacing: -0.5px;
        }

        .contact-card-form {
            background: #0f172a;
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
            max-width: 750px;
            margin-left: auto;
            margin-right: auto;
        }

        /* Glassmorphism Input Field Styles */
        .contact-card-form .form-label {
            font-family: 'Space Grotesk', sans-serif;
            color: #d1d5db;
            font-weight: 600;
            font-size: 0.9rem;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .contact-card-form .form-control {
            background-color: #030712 !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            color: #ffffff !important;
            border-radius: 12px;
            padding: 12px 16px;
            transition: all 0.3s cubic-bezier(0.165, 0.84, 0.44, 1);
        }

        .contact-card-form .form-control:focus {
            background-color: #030712 !important;
            border-color: #EF6F27 !important;
            box-shadow: 0 0 15px rgba(239, 111, 39, 0.25) !important;
            outline: none;
        }

        .contact-card-form textarea.form-control {
            border-radius: 16px;
            resize: none;
        }

        /* Action Form Buttons Layout Overrides */
        .contact-submit-btn {
            background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%);
            color: #ffffff !important;
            font-weight: 700;
            font-family: 'Space Grotesk', sans-serif;
            letter-spacing: 1px;
            text-transform: uppercase;
            border: none;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 8px 25px rgba(239, 111, 39, 0.2);
        }

        .contact-submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(239, 111, 39, 0.4);
        }

        .contact-submit-btn:active {
            transform: scale(0.97);
        }
    </style>
</head>

<body>

<%@ include file="components/header.jsp" %>

<main class="overflow-hidden">

    <section class="container sections" id="contact">

        <!-- Section Intro Elements -->
        <div class="text-center mb-5 animate__animated animate__fadeInDown">
            <span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Communication Channel</span>
            <h2 class="contact-title-section fw-extrabold text-gradient">CONTACT US</h2>
            <p class="text-muted form-desc max-w-md mx-auto">Reach out to us for macro customization setups or corporate meal prep timelines.</p>
        </div>

        <!-- Premium Bound Form Wrapper Card -->
        <div class="contact-card-form p-4 p-md-5 mt-2" data-aos="fade-up" data-aos-duration="1000">
            <form action="ContactServlet" method="post">

                <div class="row row-cols-1 row-cols-md-2 g-4 mb-4">
                    <div class="col">
                        <label class="form-label">First Name <span class="text-orange">*</span></label>
                        <input type="text" name="firstName" class="form-control" placeholder="John" required>
                    </div>

                    <div class="col">
                        <label class="form-label">Last Name <span class="text-orange">*</span></label>
                        <input type="text" name="lastName" class="form-control" placeholder="Doe" required>
                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label">Email Address <span class="text-orange">*</span></label>
                    <input type="email" name="email" class="form-control" placeholder="johndoe@gmail.com" required>
                </div>

                <div class="mb-4">
                    <label class="form-label">Message Details <span class="text-orange">*</span></label>
                    <textarea name="message" class="form-control" rows="4" placeholder="Describe your macro tracking requirements or query specifics..." required></textarea>
                </div>

                <div class="text-center mt-5">
                    <button type="submit" class="btn contact-submit-btn d-inline-block px-5 py-3 rounded-pill">
                        Send Message <i class="fa-solid fa-paper-plane ms-2 small"></i>
                    </button>
                </div>

            </form>
        </div>

    </section>

</main>

<%@ include file="components/footer.jsp" %>

<!-- JS Dependencies -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>
    // Initialize Scroll Animations Configuration
    AOS.init({
        once: true,
        mirror: false
    });
</script>

</body>
</html>