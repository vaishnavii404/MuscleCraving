package com.musclecraving.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.musclecraving.dao.CartDAO;
import com.musclecraving.dao.ProductDAO;
import com.musclecraving.model.Cart;
import com.musclecraving.model.Product;
import com.musclecraving.model.User;



@WebServlet("/category")
public class CategoryProductsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    	response.setHeader("Pragma", "no-cache");
    	response.setDateHeader("Expires", 0);

        String category = request.getParameter("type");

        ProductDAO dao = new ProductDAO();
        List<Product> products;

        if (category == null || category.equals("all")) {
            products = dao.getAllProducts();
        } else {
            products = dao.getByCategory(category);
        }

        User user = (User) request.getSession().getAttribute("user");

        Map<Integer, Integer> cartQtyMap = new HashMap<>();

        if (user != null) {
            List<Cart> cartList = CartDAO.getCartByUserId(user.getId());

            for (Cart cart : cartList) {
                cartQtyMap.put(cart.getProductId(), cart.getQuantity());
            }
        }

        request.setAttribute("products", products);
        request.setAttribute("category", category);
        request.setAttribute("cartQtyMap", cartQtyMap);

        request.getRequestDispatcher("category.jsp").forward(request, response);
    }
}