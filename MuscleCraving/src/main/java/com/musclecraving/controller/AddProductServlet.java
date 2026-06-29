package com.musclecraving.controller;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.ProductDAO;
import com.musclecraving.model.Product;

@MultipartConfig
@WebServlet("/AddProductServlet")
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ---------- SAFE INPUT READ ----------
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String desc = request.getParameter("description");
        String calStr = request.getParameter("calories");
        String proteinStr = request.getParameter("protein");

        // ---------- VALIDATION ----------
        if (name == null || name.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty() ||
            calStr == null || calStr.trim().isEmpty() ||
            proteinStr == null || proteinStr.trim().isEmpty()) {

            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
            return;
        }

        double price;
        int calories;
        int protein;

        try {
            price = Double.parseDouble(priceStr);
            calories = Integer.parseInt(calStr);
            protein = Integer.parseInt(proteinStr);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Price, calories, and protein must be valid numbers");
            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
            return;
        }

        // ---------- FILE UPLOAD ----------
        Part filePart = request.getPart("imageFile");
        String fileName = null;

        if (filePart != null && filePart.getSubmittedFileName() != null &&
            !filePart.getSubmittedFileName().trim().isEmpty()) {

            fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();

            String uploadPath = getServletContext().getRealPath("/images/Background");
            File uploadDir = new File(uploadPath);

            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            filePart.write(uploadPath + File.separator + fileName);
        }

        // ---------- CREATE PRODUCT ----------
        Product product = new Product();
        product.setName(name.trim());
        product.setCategory(category.trim());
        product.setPrice(price);
        product.setImage(fileName);
        product.setDescription(desc != null ? desc.trim() : "");
        product.setCalories(calories);
        product.setProtein(protein);

        ProductDAO dao = new ProductDAO();

        boolean success = dao.addProduct(product);

        if (success) {
            response.sendRedirect("ViewProductsServlet");
        } else {
            request.setAttribute("error", "Failed to add product");
            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
        }
    }
}