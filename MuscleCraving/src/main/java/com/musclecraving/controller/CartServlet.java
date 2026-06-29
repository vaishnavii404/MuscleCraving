package com.musclecraving.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.CartDAO;
import com.musclecraving.dao.ProductDAO;
import com.musclecraving.model.Cart;
import com.musclecraving.model.Product;
import com.musclecraving.model.User;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("remove".equals(action)) {
            int cartId = Integer.parseInt(request.getParameter("id"));
            CartDAO.removeCartItem(cartId, user.getId());
            response.sendRedirect("OrderServlet");
            return;
        }

        if ("decrease".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            CartDAO.decreaseCartQuantity(user.getId(), productId);
            response.getWriter().print("success");
            return;
        }

        if ("add".equals(action)) {
            String productIdParam = request.getParameter("productId");

            if (productIdParam == null || productIdParam.trim().isEmpty()) {
                response.sendRedirect("Menu.jsp");
                return;
            }

            int productId = Integer.parseInt(productIdParam);

            ProductDAO productDAO = new ProductDAO();
            Product product = productDAO.getProductById(productId);

            if (product == null) {
                response.sendRedirect("Menu.jsp");
                return;
            }

            int quantity = 1;
            String quantityParam = request.getParameter("quantity");

            if (quantityParam != null && !quantityParam.trim().isEmpty()) {
                quantity = Integer.parseInt(quantityParam);
            }

            if (quantity < 1) {
                quantity = 1;
            }

            Cart cart = new Cart();
            cart.setUserId(user.getId());
            cart.setProductId(productId);
            cart.setQuantity(quantity);

            CartDAO.saveOrUpdateCart(cart);

            String redirect = request.getParameter("redirect");

            if ("checkout".equals(redirect)) {
                response.sendRedirect("OrderServlet");
            } else {
                response.getWriter().print("success");
            }

            return;
        }

        response.sendRedirect("Menu.jsp");
    }
}