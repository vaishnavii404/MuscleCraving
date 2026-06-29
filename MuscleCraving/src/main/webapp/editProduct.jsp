<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.musclecraving.model.Product"%>

<%
Product product = (Product) request.getAttribute("product");

if (product == null) {
    response.sendRedirect("ViewProductsServlet");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product | MuscleCraving</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <script src="${pageContext.request.contextPath}/js/script.js"></script>

    <style>
        body {
            background-color: #030712;
            background-image: 
                radial-gradient(at 0% 0%, rgba(239, 111, 39, 0.07) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(255, 62, 62, 0.05) 0px, transparent 50%);
            font-family: 'Space Grotesk', sans-serif;
            color: #f3f4f6;
            min-height: 100vh;
            padding-bottom: 3rem;
        }

        /* Glassmorphic Form Card */
        .glass-card {
            background: rgba(3, 7, 18, 0.6);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 16px;
            padding: 2.5rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .page-title {
            font-weight: 700;
            letter-spacing: -0.5px;
            background: linear-gradient(90deg, #f3f4f6, #9ca3af);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Premium Form Control Styling */
        .form-label-custom {
            font-weight: 500;
            color: #9ca3af;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
        }

        .form-control, .form-select {
            background-color: rgba(255, 255, 255, 0.03) !important;
            border: 1px solid rgba(255, 255, 255, 0.08) !important;
            color: #ffffff !important;
            border-radius: 8px;
            padding: 0.75rem 1rem;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus {
            background-color: rgba(255, 255, 255, 0.05) !important;
            border-color: #EF6F27 !important;
            box-shadow: 0 0 0 4px rgba(239, 111, 39, 0.15) !important;
        }

        /* Dropdown options fix for dark background */
        .form-select option {
            background-color: #030712;
            color: #ffffff;
        }

        /* Custom file input text styling */
        .form-control[type="file"]::-webkit-file-upload-button {
            background: rgba(255, 255, 255, 0.1);
            color: #fff;
            border: none;
            border-radius: 4px;
            padding: 0.25rem 0.75rem;
            margin-right: 1rem;
        }

        /* Image Preview Box */
        .img-preview-container {
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 12px;
            padding: 8px;
            background: rgba(255, 255, 255, 0.02);
            display: inline-block;
        }
        
        .img-preview-container img {
            border-radius: 8px;
            object-fit: cover;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }

        /* Buttons Styling */
        .btn-submit-gradient {
            background: linear-gradient(135deg, #EF6F27 0%, #ff3e3e 100%);
            border: none;
            color: #ffffff;
            font-weight: 600;
            padding: 0.75rem 2rem;
            border-radius: 8px;
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .btn-submit-gradient:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(239, 111, 39, 0.3);
            color: #ffffff;
        }

        .btn-cancel-custom {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.08);
            color: #9ca3af;
            font-weight: 500;
            padding: 0.75rem 2rem;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .btn-cancel-custom:hover {
            background: rgba(255, 255, 255, 0.1);
            color: #f3f4f6;
            border-color: rgba(255, 255, 255, 0.2);
        }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            
            <div class="glass-card">
                
                <div class="d-flex align-items-center mb-4 pb-2 border-bottom border-secondary border-opacity-25">
                    <i class="bi bi-pencil-square fs-3 text-slice me-3" style="color: #EF6F27;"></i>
                    <h2 class="page-title m-0">Edit Product</h2>
                </div>

                <form action="UpdateProductServlet" method="post" enctype="multipart/form-data">

                    <input type="hidden" name="id" value="<%=product.getId()%>">
                    <input type="hidden" name="oldImage" value="<%=product.getImage()%>">

                    <div class="row">
                        <div class="col-md-12 mb-3">
                            <label class="form-label-custom">Product Name</label>
                            <input type="text" name="name" value="<%=product.getName()%>" class="form-control" placeholder="Enter product name" required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label-custom">Category</label>
                            <select name="category" class="form-select" required>
                                <option value="breakfast" <%= "breakfast".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Breakfast</option>
                                <option value="lunch" <%= "lunch".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Lunch</option>
                                <option value="dinner" <%= "dinner".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Dinner</option>
                                <option value="snacks" <%= "snacks".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Snacks</option>
                                <option value="dessert" <%= "dessert".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Dessert</option>
                                <option value="salads" <%= "salads".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Salads</option>
                                <option value="soups" <%= "soups".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Soups</option>
                                <option value="smoothie" <%= "smoothie".equalsIgnoreCase(product.getCategory()) ? "selected" : "" %>>Smoothie</option>
                            </select>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label-custom">Price ($)</label>
                            <input type="number" step="0.01" name="price" value="<%=product.getPrice()%>" class="form-control" placeholder="0.00" required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label-custom">Calories (kcal)</label>
                            <input type="number" name="calories" value="<%=product.getCalories()%>" class="form-control" min="0" placeholder="0" required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label-custom">Protein (grams)</label>
                            <input type="number" name="protein" value="<%=product.getProtein()%>" class="form-control" min="0" placeholder="0" required>
                        </div>

                        <div class="col-md-4 mb-3">
                            <label class="form-label-custom d-block">Current Asset Image</label>
                            <div class="img-preview-container">
                                <img src="<%=request.getContextPath()%>/images/Background/<%=product.getImage()%>" width="100" height="100" alt="Product Thumbnail">
                            </div>
                        </div>

                        <div class="col-md-8 mb-3 d-flex flex-column justify-content-end">
                            <label class="form-label-custom">Replace Product Image</label>
                            <input type="file" name="imageFile" class="form-control" accept=".png,.jpg,.jpeg">
                        </div>

                        <div class="col-md-12 mb-4">
                            <label class="form-label-custom">Product Description Layout</label>
                            <textarea name="description" class="form-control" rows="4" placeholder="Describe nutritional info or meal details..."><%=product.getDescription()%></textarea>
                        </div>
                    </div>

                    <div class="d-flex gap-3 justify-content-end mt-2">
                        <a href="ViewProductsServlet" class="btn btn-cancel-custom d-inline-flex align-items-center">Cancel</a>
                        <button type="submit" class="btn btn-submit-gradient d-inline-flex align-items-center">Update Product</button>
                    </div>

                </form>
            </div>

        </div>
    </div>
</div>

</body>
</html>