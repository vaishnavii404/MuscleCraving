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
@WebServlet("/UpdateProductServlet")
public class UpdateProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ---------- SAFE ID ----------
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect("ViewProductsServlet");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("ViewProductsServlet");
            return;
        }

        // ---------- SAFE INPUT ----------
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

            response.sendRedirect("ViewProductsServlet");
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
            response.sendRedirect("ViewProductsServlet");
            return;
        }

        // ---------- GET OLD PRODUCT ----------
        ProductDAO dao = new ProductDAO();
        Product existing = dao.getProductById(id);

        if (existing == null) {
            response.sendRedirect("ViewProductsServlet");
            return;
        }

        // ---------- FILE HANDLING ----------
        Part filePart = request.getPart("imageFile");
        String imageName = existing.getImage();

        if (filePart != null &&
            filePart.getSubmittedFileName() != null &&
            !filePart.getSubmittedFileName().trim().isEmpty()) {

            // NO RENAMING (as you requested)
            imageName = filePart.getSubmittedFileName();

            String uploadPath = getServletContext().getRealPath("/images/Background");
            File uploadDir = new File(uploadPath);

            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            // overwrite same file if exists (safe behavior for your setup)
            filePart.write(uploadPath + File.separator + imageName);
        }

        // ---------- UPDATE PRODUCT ----------
        Product product = new Product();
        product.setId(id);
        product.setName(name.trim());
        product.setCategory(category.trim());
        product.setPrice(price);
        product.setDescription(desc != null ? desc.trim() : "");
        product.setCalories(calories);
        product.setProtein(protein);
        product.setImage(imageName);

        dao.updateProduct(product);

        response.sendRedirect("ViewProductsServlet");
    }
}