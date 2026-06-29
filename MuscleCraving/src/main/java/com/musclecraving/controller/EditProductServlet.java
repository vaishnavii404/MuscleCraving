package com.musclecraving.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.ProductDAO;
import com.musclecraving.model.Product;

@WebServlet("/EditProductServlet")
public class EditProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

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

        ProductDAO dao = new ProductDAO();
        Product product = dao.getProductById(id);

        if (product == null) {
            response.sendRedirect("ViewProductsServlet");
            return;
        }

        request.setAttribute("product", product);
        request.getRequestDispatcher("editProduct.jsp")
               .forward(request, response);
    }
}