<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Muscle Cravings</title>
    <!-- CSS Dependencies -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Animation Engines -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://unpkg.com/aos@2.3.1/dist/aos.css">
    <!-- Custom Style Sheet -->
    <link rel="stylesheet" href="./css/style.css">
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    
    <style>
        /* Section-specific Aesthetic Extensions */
        .about-hero-title {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 2.8rem;
            line-height: 1.2;
            letter-spacing: -1px;
        }
        
        .about-text {
            color: #9ca3af;
            font-size: 1.05rem;
            line-height: 1.8;
            text-align: justify;
        }

        .team-title-area h2 {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 3rem;
            letter-spacing: 2px;
        }

        /* Team Cards Design styling */
        .team-card {
            background: #0f172a;
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 16px;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        }

        .team-card:hover {
            transform: translateY(-10px);
            border-color: rgba(239, 111, 39, 0.3);
            box-shadow: 0 20px 40px rgba(239, 111, 39, 0.1);
        }

        .team-img-wrapper {
            overflow: hidden;
            position: relative;
        }

        .team-img-wrapper img {
            transition: transform 0.5s ease;
            height: 600px;
            object-fit: cover;
        }

        .team-card:hover .team-img-wrapper img {
            transform: scale(1.04);
        }

        .team-caption {
            padding: 1.5rem;
            background: linear-gradient(180deg, rgba(15, 23, 42, 0.8) 0%, #0f172a 100%);
        }

        .team-caption h3 {
            font-size: 1.1rem;
            color: #9ca3af;
            font-weight: 500;
            margin: 0;
        }
    </style>
</head>
<body>
    <%@ include file="components/header.jsp" %>
    
    <main class="overflow-hidden">
        <!-- BRAND CULTURE HISTORY VIEW -->
        <section class="container-fluid sections">
            <section class="container">
                <div class="pb-5 text-center animate__animated animate__fadeInDown">
                    <span class="badge premium-badge mb-3 px-3 py-2 text-uppercase tracking-wider">The Support System</span>
                    <h1 class="about-hero-title fw-extrabold text-gradient">WE ARE NOT JUST A TEAM,<br>WE ARE FAMILY</h1>
                </div>
                
                <div class="row row-cols-1 row-cols-lg-2 g-5 align-items-center">
                    <div class="animate__animated animate__fadeInLeft card-hover-effect">
                        <img src="./images/Background/team.avif" class="rounded-4 shadow-2xl img-glow" alt="Team Support Grid">
                    </div>
                    <div class="animate__animated animate__fadeInRight">
                        <div class="accent-line mb-4"></div>
                        <p class="about-text mb-4">
                            We believe that the best results come from the strongest support systems. Our team is bonded by a shared obsession: seeing you crush your goals. We don’t just see ourselves as a food service; we see ourselves as your <span class="highlight-text">silent training partner</span>, the one making sure your nutrition is locked in while you focus on the grind. Every recipe we develop and every meal we pack is handled with the care of someone who truly wants to see you win.
                        </p>
                        <p class="about-text mb-4">
                            At Musclecraving, family isn't just a buzzword we use for the aesthetic, it’s our entire operating system. We know that the journey to a better physique can be lonely and exhausting, which is why we’ve built a culture that celebrates every PR and supports you through every plateau.
                        </p>
                        <p class="about-text">
                            Our commitment goes beyond the macros and the packaging. We’ve spent years in the gym and in the kitchen, refining what it means to eat for performance without losing the joy of a great meal. We’re here to prove that with the right fuel and a team that’s got your back, reaching your peak isn't just a possibility <span class="highlight-text">it’s an inevitability</span>.
                        </p>
                    </div>
                </div>
            </section>
        </section>

        <!-- TEAM CARDS SECTION -->
        <section class="container-fluid sections">
            <section class="container">
                <div class="team-title-area d-lg-flex justify-content-between align-items-end border-bottom border-secondary border-opacity-25 pb-4 mb-5" data-aos="fade-up">
                    <div>
                        <h2 class="fw-extrabold text-gradient-alt m-0">OUR TEAM</h2>
                        <p class="text-highlite m-0 pt-2">The masterminds behind the precision macro formulations</p>
                    </div>
                    <div class="mt-3 mt-lg-0">
                        <span class="highlight-text fw-bold tracking-wider text-uppercase fs-6">Meet the Experts</span>
                    </div>
                </div>
                
                <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                    <!-- Member 1 -->
                    <div class="col" data-aos="fade-up" data-aos-delay="100">
                        <div class="team-card">
                            <figure class="m-0">
                                <div class="team-img-wrapper">
                                    <img src="./images/Background/chef-1.avif" alt="Marinka Sulis">
                                </div>
                                <figcaption class="team-caption">
                                    <strong class="text-warning d-block mb-1 tracking-wide">MARINKA SULIS</strong>
                                    <h3>Founder & CEO</h3>
                                </figcaption>
                            </figure>
                        </div>
                    </div>
                    
                    <!-- Member 2 -->
                    <div class="col" data-aos="fade-up" data-aos-delay="300">
                        <div class="team-card">
                            <figure class="m-0">
                                <div class="team-img-wrapper">
                                    <img src="./images/Background/chef-3.avif" alt="Roy Coleman">
                                </div>
                                <figcaption class="team-caption">
                                    <strong class="text-warning d-block mb-1 tracking-wide">ROY COLEMAN</strong>
                                    <h3>Chief Executive Chef</h3>
                                </figcaption>
                            </figure>
                        </div>
                    </div>
                    
                    <!-- Member 3 -->
                    <div class="col" data-aos="fade-up" data-aos-delay="500">
                        <div class="team-card">
                            <figure class="m-0">
                                <div class="team-img-wrapper">
                                    <img src="./images/Background/chef-2.avif" alt="Teresa Mayer">
                                </div>
                                <figcaption class="team-caption">
                                    <strong class="text-warning d-block mb-1 tracking-wide">TERESA MAYER</strong>
                                    <h3>Marketing Director</h3>
                                </figcaption>
                            </figure>
                        </div>
                    </div>
                </div>
            </section>
        </section>
    </main>

    <%@ include file="components/footer.jsp" %>
    
    <!-- JS Dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>
        // Initialize On-Scroll Animation Engine
        AOS.init({
            once: true,
            mirror: false
        });
    </script>
</body>
</html>