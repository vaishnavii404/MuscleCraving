package com.musclecraving.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.AddressDAO;
import com.musclecraving.dao.CartDAO;
import com.musclecraving.dao.ProductDAO;
import com.musclecraving.model.Address;
import com.musclecraving.model.Cart;
import com.musclecraving.model.Product;
import com.musclecraving.model.User;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Cart> cartList = CartDAO.getCartByUserId(user.getId());
        Address address = AddressDAO.getAddressByUserId(user.getId());

        ProductDAO productDAO = new ProductDAO();
        Map<Integer, Product> productMap = new HashMap<>();

        int subtotal = 0;

        for (Cart cart : cartList) {
            Product product = productDAO.getProductById(cart.getProductId());

            if (product != null) {
                productMap.put(cart.getProductId(), product);
                subtotal += ((int) Math.round(product.getPrice())) * cart.getQuantity();
            }
        }

        int delivery = subtotal > 0 ? 10 : 0;
        int total = subtotal + delivery;

        request.setAttribute("cartList", cartList);
        request.setAttribute("productMap", productMap);
        request.setAttribute("address", address);
        request.setAttribute("subtotal", subtotal);
        request.setAttribute("delivery", delivery);
        request.setAttribute("total", total);

        request.getRequestDispatcher("Order.jsp").forward(request, response);
    }
}