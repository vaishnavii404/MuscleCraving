<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Product - Muscle Cravings Console</title>

<!-- CSS Dependencies & Animation Engines -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<script src="${pageContext.request.contextPath}/js/script.js"></script>

<style>
/* Layout Core Theme Adjustments */
body {
    background-color: #030712;
    color: #f3f4f6;
    font-family: 'Plus Jakarta Sans', sans-serif;
    min-height: 100vh;
    padding-bottom: 60px;
}

.form-title-section {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 2.5rem;
    letter-spacing: -0.5px;
}

/* Premium Form Panel Card Layout */
.form-card-wrapper {
    background: #0f172a;
    border: 1px solid rgba(255, 255, 255, 0.05);
    border-radius: 24px;
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
    max-width: 800px;
    margin: 0 auto;
}

/* Premium Form Typography & Input Customization */
.form-card-wrapper .form-label {
    font-family: 'Space Grotesk', sans-serif;
    color: #d1d5db;
    font-weight: 600;
    font-size: 0.85rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    margin-bottom: 8px;
}

.form-card-wrapper .form-control, .form-card-wrapper .form-select {
    background-color: #030712 !important;
    border: 1px solid rgba(255, 255, 255, 0.1) !important;
    color: #ffffff !important;
    border-radius: 12px;
    padding: 12px 16px;
    transition: all 0.3s cubic-bezier(0.165, 0.84, 0.44, 1);
}

.form-card-wrapper .form-control:focus, .form-card-wrapper .form-select:focus {
    border-color: #EF6F27 !important;
    box-shadow: 0 0 15px rgba(239, 111, 39, 0.25) !important;
    outline: none;
}

/* Form Selection Dropdown Items Background Adjustment */
.form-card-wrapper .form-select option {
    background-color: #0f172a;
    color: #ffffff;
}

.form-card-wrapper textarea.form-control {
    border-radius: 16px;
    resize: none;
}

/* Customize modern file picker look */
.form-card-wrapper input[type="file"]::file-selector-button {
    background: rgba(255, 255, 255, 0.05);
    color: #ffffff;
    border: 1px solid rgba(255, 255, 255, 0.1);
    border-radius: 6px;
    padding: 2px 12px;
    margin-right: 12px;
    transition: all 0.2s ease;
    cursor: pointer;
}

.form-card-wrapper input[type="file"]::file-selector-button:hover {
    background: rgba(255, 255, 255, 0.1);
}

/* Action Control Items */
.action-btn {
    font-family: 'Space Grotesk', sans-serif;
    font-weight: 700 !important;
    letter-spacing: 0.5px;
    text-transform: uppercase;
    border-radius: 50px !important;
    padding: 12px 32px !important;
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275) !important;
}

.action-btn.save-primary {
    background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%) !important;
    color: #ffffff !important;
    border: none !important;
    box-shadow: 0 8px 25px rgba(239, 111, 39, 0.2);
}

.action-btn.save-primary:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 30px rgba(239, 111, 39, 0.4);
}

.action-btn.cancel-secondary {
    background: transparent !important;
    border: 2px solid rgba(255, 255, 255, 0.1) !important;
    color: #9ca3af !important;
}

.action-btn.cancel-secondary:hover {
    border-color: #ffffff !important;
    color: #ffffff !important;
    background: rgba(255, 255, 255, 0.05) !important;
}

.alert-custom-error {
    background: rgba(220, 53, 69, 0.1);
    border: 1px solid rgba(220, 53, 69, 0.2);
    color: #f87171;
    border-radius: 16px;
}
</style>
</head>

<body>

<div class="container mt-5 animate__animated animate__fadeIn">

    <!-- Header Frame -->
    <div class="text-center mb-5">
        <span class="badge premium-badge mb-2 px-3 py-2 text-uppercase tracking-wider">Inventory Ingestion</span>
        <h2 class="form-title-section fw-extrabold text-gradient">ADD NEW PRODUCT</h2>
    </div>

    <!-- Error Handling Log Output Block -->
    <%
    String error = (String) request.getAttribute("error");
    if (error != null) {
    %>
        <div class="alert alert-custom-error text-center py-3 mb-4 max-w-md mx-auto animate__animated animate__shakeX">
            <i class="fa-solid fa-triangle-exclamation me-2"></i> <%= error %>
        </div>
    <%
    }
    %>

    <!-- Core Ingestion Form Panel Content Wrapper -->
    <div class="form-card-wrapper p-4 p-md-5">
        <form action="AddProductServlet" method="post" enctype="multipart/form-data">

            <div class="row g-4 mb-4">
                <div class="col-md-6">
                    <label class="form-label">Product Name <span class="text-orange">*</span></label>
                    <input type="text" name="name" class="form-control" placeholder="E.g. Anabolic Chicken Rice" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Category Assignment <span class="text-orange">*</span></label>
                    <select name="category" class="form-select" required>
                        <option value="">Select Category</option>
                        <option value="breakfast">Breakfast</option>
                        <option value="lunch">Lunch</option>
                        <option value="dinner">Dinner</option>
                        <option value="snacks">Snacks</option>
                        <option value="dessert">Dessert</option>
                        <option value="salads">Salads</option>
                        <option value="soups">Soups</option>
                        <option value="smoothie">Smoothie</option>
                    </select>
                </div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-md-4">
                    <label class="form-label">Base Price (INR) <span class="text-orange">*</span></label>
                    <input type="number" step="0.01" name="price" class="form-control" placeholder="0.00" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Target Calories <span class="text-orange">*</span></label>
                    <input type="number" name="calories" class="form-control" min="0" placeholder="0" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Protein Distribution (g) <span class="text-orange">*</span></label>
                    <input type="number" name="protein" class="form-control" min="0" placeholder="0" required>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label">Product Image File Reference <span class="text-orange">*</span></label>
                <input type="file" name="imageFile" class="form-control" accept=".png,.jpg,.jpeg" required>
                <div class="form-text text-muted-light mt-1" style="font-size: 0.75rem;">Accepted file structural parameters: PNG, JPG, or JPEG imagery.</div>
            </div>

            <div class="mb-5">
                <label class="form-label">Macro Insights / Description</label>
                <textarea name="description" class="form-control" rows="4" placeholder="Document specific item descriptions, allergens, or micro-breakdowns..."></textarea>
            </div>

            <!-- Action Controls Layer -->
            <div class="d-flex flex-sm-row flex-column justify-content-end gap-3 mt-4">
                <a href="ViewProductsServlet" class="btn action-btn cancel-secondary order-2 order-sm-1">
                    <i class="fa-solid fa-xmark me-2"></i>Cancel
                </a>
                <button type="submit" class="btn action-btn save-primary order-1 order-sm-2">
                    <i class="fa-solid fa-floppy-disk me-2"></i>Save Product
                </button>
            </div>

        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>