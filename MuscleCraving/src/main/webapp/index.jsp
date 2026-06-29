<%
    com.musclecraving.model.User user =
        (com.musclecraving.model.User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp"); 
        return;
    }
%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Muscle Cravings</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://unpkg.com/aos@2.3.1/dist/aos.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

	<%@ include file="components/header.jsp" %>

<main class="overflow-hidden">
    <section class="container sec-1 mb-md-5 mt-lg-0 sections pt-5">
        <div class="row row-cols-1 row-cols-md-2 g-5 align-items-center">
            <div class="d-flex flex-column justify-content-center align-items-center align-items-md-start animate__animated animate__fadeInLeft">
                <div class="text-center content">
                    <span class="badge premium-badge mb-3 px-3 py-2 text-uppercase tracking-wider">Premium Fitness Nutrition</span>
                    <h2 class="headings first fw-extrabold text-gradient">HEALTHY INSIDE,<br>FRESH OUTSIDE</h2>
                    <p class="mt-3 para text-highlite">Manifest a better pump through better food!</p>
                    <a href="contact.jsp" class="buttons custom-btn d-inline-block px-5 py-3 rounded-pill mt-4 shadow-lg">
                        Reach Out <i class="fa-solid fa-arrow-right ms-2 transition-icon"></i>
                    </a>
                </div>

                <div class="bottom-image d-flex justify-content-center mt-5 mb-3 mb-md-0 card-hover-effect">
                    <img src="${pageContext.request.contextPath}/images/Background/hero-img1.jpeg" class="w-75 rounded-4 shadow-2xl img-glow" alt="speaker-img" />
                </div>
            </div>

            <div class="side-image part-1 animate__animated animate__fadeInRight">
                <div class="image-wrapper pattern-bg">
                    <img src="${pageContext.request.contextPath}/images/Background/hero-img2.jpg" class="rounded-4 shadow-2xl" alt="img-2">
                </div>
            </div>
        </div>
    </section>

    <section class="container sec-2 sections" data-aos="fade-up" data-aos-duration="1000">
        <div class="row row-cols-1 row-cols-md-2 g-5 align-items-center">
            <div class="side-image card-hover-effect">
                <img src="${pageContext.request.contextPath}/images/Background/home-banner1.jpg" class="rounded-4 shadow-2xl" alt="img-3">
            </div>

            <div class="side-content ps-md-5">
                <div class="accent-line mb-3"></div>
                <h2 class="headings mb-3 fw-extrabold text-gradient-alt">ABOUT US</h2>
                <strong class="sub-heading d-block mb-3 text-warning"><i class="fa-solid fa-dumbbell text-orange animate-bounce"></i> Manifesting that 24/7 pump</strong>
                <p class="mt-3 text-start lead-para">
                    We know the routine: you’re putting in the work, but the food isn’t fueling the vibe.
                    Musclecraving was born to bridge the gap between <span class="highlight-text">clean eating</span> and <span class="highlight-text">actual cravings.</span>
                </p>
                <p class="text-start text-highlite">
                    We’re obsessed with the science of the pump and the art of a good meal.
                    Every dish we create is designed to look good on your feed and work even harder for your muscles.
                    Because let’s be real—life is too short for boring macros.
                </p>

                <div class="text-center text-lg-start mt-4 mb-5">
                    <a href="about.jsp" class="buttons custom-btn outline d-inline-block px-5 py-3 rounded-pill">Read More</a>
                </div>
            </div>
        </div>
    </section>

    <section class="container sections" data-aos="zoom-in" data-aos-duration="1000">
        <div class="text-center mb-5">
            <h2 class="headings d-inline-block position-relative fw-extrabold text-gradient-alt mb-2">HOW IT WORKS</h2>
            <p class="text-highlite">Fueling your body has never been this seamless</p>
        </div>

        <div class="row row-cols-1 row-cols-md-3 g-4 pt-4">
            <div class="col" data-aos="fade-up" data-aos-delay="100">
                <div class="feature-card text-center p-5 h-100 rounded-4 highlight-card">
                    <div class="icon-box mb-4 mx-auto">
                        <i class="fa-solid fa-mug-saucer"></i>
                    </div>
                    <h4 class="fw-bold mb-3 text-white">Choose Your Favorite</h4>
                    <p class="text-light">Select your targeted macros or customized meals and order instantly. Fast, structured setup tailored for performance.</p>
                </div>
            </div>

            <div class="col" data-aos="fade-up" data-aos-delay="300">
                <div class="feature-card text-center p-5 h-100 rounded-4 highlight-card">
                    <div class="icon-box mb-4 mx-auto">
                        <i class="fa-solid fa-heart"></i>
                    </div>
                    <h4 class="fw-bold mb-3 text-white">Cooked With Precision</h4>
                    <p class="text-muted-light">We balance clean culinary art with perfect macro distributions. No dirty bulking, no bland taste profiles.</p>
                </div>
            </div>

            <div class="col" data-aos="fade-up" data-aos-delay="500">
                <div class="feature-card text-center p-5 h-100 rounded-4 highlight-card">
                    <div class="icon-box mb-4 mx-auto">
                        <i class="fa-solid fa-utensils"></i>
                    </div>
                    <h4 class="fw-bold mb-3 text-white">Eat and Enjoy</h4>
                    <p class="text-light">Zero meal prep stress, zero cleanup timelines. Pure clean energy directly ready for your pre and post-workout demands.</p>
                </div>
            </div>
        </div>
    </section>
</main>

<%@ include file="components/footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>
    // Initialize Scroll Animations
    AOS.init({
        once: true,
        mirror: false
    });
</script>
</body>
</html>