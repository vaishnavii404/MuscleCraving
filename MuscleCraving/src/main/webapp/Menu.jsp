<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu Categories - Muscle Cravings</title>
    <!-- CSS Dependencies -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Animation Engines -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://unpkg.com/aos@2.3.1/dist/aos.css">
    <!-- Custom Style Sheet -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        /* Menu Specific Premium Card Layout Elements */
        .menu-title-section {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 2.8rem;
            letter-spacing: -0.5px;
        }

        .premium-menu-card {
            background-color: #0f172a !important;
            border: 1px solid rgba(255, 255, 255, 0.05) !important;
            border-radius: 16px !important;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1) !important;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
        }

        .premium-menu-card .card-img {
            transition: transform 0.6s cubic-bezier(0.165, 0.84, 0.44, 1);
            object-fit: cover;
            height: 100%;
        }

        /* Gradient Glass Dark Overlay */
        .premium-menu-overlay {
            background: linear-gradient(180deg, rgba(3, 7, 18, 0.3) 0%, rgba(3, 7, 18, 0.85) 100%) !important;
            transition: all 0.4s ease !important;
        }

        .category-text-title {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 1.25rem;
            letter-spacing: 2px;
            color: #ffffff;
            transition: all 0.4s ease;
            position: relative;
            padding-bottom: 5px;
        }

        .category-text-title::after {
            content: '';
            position: absolute;
            width: 30px;
            height: 2px;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            background: #EF6F27;
            transition: width 0.4s ease;
        }

        /* Dynamic Hover Transitions */
        .premium-menu-card:hover {
            transform: translateY(-8px);
            border-color: rgba(239, 111, 39, 0.4) !important;
            box-shadow: 0 20px 40px rgba(239, 111, 39, 0.15);
        }

        .premium-menu-card:hover .card-img {
            transform: scale(1.08);
        }

        .premium-menu-card:hover .premium-menu-overlay {
            background: linear-gradient(180deg, rgba(239, 111, 39, 0.1) 0%, rgba(3, 7, 18, 0.95) 100%) !important;
        }

        .premium-menu-card:hover .category-text-title {
            color: #EF6F27;
        }

        .premium-menu-card:hover .category-text-title::after {
            width: 60px;
        }
    </style>
</head>
<body>

	<%@ include file="components/header.jsp"%>

	<main class="overflow-hidden">
		<section class="container sections mt-4">
			<div class="text-center mb-5 animate__animated animate__fadeInDown">
				<span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Fuel Optimization</span>
				<h2 class="menu-title-section fw-extrabold text-gradient">MENU CATEGORIES</h2>
				<p class="text-highlite">Select a category to sort premium macros targeted for your current physique goals</p>
			</div>

			<!-- Menu Items Responsive Grid Layer with Staggered Scroll Delays -->
			<div class="row row-cols-2 row-cols-md-2 row-cols-lg-4 g-4 mt-2">

				<!-- Breakfast Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="100">
					<a href="category?type=breakfast" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/bf-10.png" class="card-img img-fluid w-100" alt="Breakfast Nutrition Profile">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">BREAKFAST</h5>
							</div>
						</div>
					</a>
				</div>
				
				<!-- Dessert Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="200">
					<a href="category?type=dessert" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/ds-10.png" class="card-img img-fluid w-100" alt="Clean Cheat Desserts">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">DESSERT</h5>
							</div>
						</div>
					</a>
				</div>

				<!-- Dinner Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="300">
					<a href="category?type=dinner" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/dn-10.png" class="card-img img-fluid w-100" alt="Anabolic Dinner Profile">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">DINNER</h5>
							</div>
						</div>
					</a>
				</div>
				
				<!-- Snacks Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="400">
					<a href="category?type=snacks" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/sk-10.png" class="card-img img-fluid w-100" alt="High Protein Snacks">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">SNACKS</h5>
							</div>
						</div>
					</a>
				</div>

				<!-- Lunch Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="100">
					<a href="category?type=lunch" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/lu-10.png" class="card-img img-fluid w-100" alt="Midday Muscle Macro Lunch">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">LUNCH</h5>
							</div>
						</div>
					</a>
				</div>

				<!-- Salads Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="200">
					<a href="category?type=salads" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/sd-10.png" class="card-img img-fluid w-100" alt="Micronutrient Loaded Salads">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">SALADS</h5>
							</div>
						</div>
					</a>
				</div>

				<!-- Soups Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="300">
					<a href="category?type=soups" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/sp-10.png" class="card-img img-fluid w-100" alt="Recovery Soups">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">SOUPS</h5>
							</div>
						</div>
					</a>
				</div>

				<!-- Smoothie Column -->
				<div class="col" data-aos="fade-up" data-aos-delay="400">
					<a href="category?type=smoothie" class="text-decoration-none d-block h-100">
						<div class="card border-0 overflow-hidden premium-menu-card h-100">
							<img src="${pageContext.request.contextPath}/images/Background/sm-10.png" class="card-img img-fluid w-100" alt="Pre/Post Workout Shakes">
							<div class="card-img-overlay d-flex align-items-end justify-content-center premium-menu-overlay pb-4">
								<h5 class="category-text-title mb-0 fw-bold text-uppercase">SMOOTHIES</h5>
							</div>
						</div>
					</a>
				</div>

			</div>
		</section>
	</main>

	<%@ include file="components/footer.jsp"%>

	<!-- JS Dependencies -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
	<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
	<script>
		// Initialize Animation Framework
		AOS.init({
			once: true,
			mirror: false
		});
	</script>
</body>
</html>