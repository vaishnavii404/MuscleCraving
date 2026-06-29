package com.musclecraving.controller;

import java.io.IOException;
import java.util.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.AddressDAO;
import com.musclecraving.dao.CartDAO;
import com.musclecraving.dao.OrderDAO;
import com.musclecraving.dao.OrderItemDAO;
import com.musclecraving.dao.ProductDAO;
import com.musclecraving.model.Address;
import com.musclecraving.model.Cart;
import com.musclecraving.model.Order;
import com.musclecraving.model.OrderItem;
import com.musclecraving.model.Product;
import com.musclecraving.model.User;

@WebServlet("/AddressServlet")
public class AddressServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Cart> cartList = CartDAO.getCartByUserId(user.getId());

        if (cartList == null || cartList.isEmpty()) {
            response.sendRedirect("OrderServlet");
            return;
        }

        Address address = new Address();
        address.setUserId(user.getId());
        address.setFullName(request.getParameter("fullName"));
        address.setMobile(request.getParameter("mobile"));
        address.setHouse(request.getParameter("house"));
        address.setStreet(request.getParameter("street"));
        address.setCity(request.getParameter("city"));
        address.setPincode(request.getParameter("pincode"));
        address.setLandmark(request.getParameter("landmark"));

        AddressDAO.saveOrUpdateAddress(address);

        ProductDAO productDAO = new ProductDAO();

        int subtotal = 0;

        for (Cart cart : cartList) {
            Product product = productDAO.getProductById(cart.getProductId());

            if (product != null) {
                int price = (int) Math.round(product.getPrice());
                subtotal += price * cart.getQuantity();
            }
        }

        if (subtotal <= 0) {
            response.sendRedirect("OrderServlet");
            return;
        }

        int delivery = 10;
        int total = subtotal + delivery;

        String paymentMethod = request.getParameter("paymentMethod");

        if (paymentMethod == null || paymentMethod.trim().isEmpty()) {
            paymentMethod = "Cash on Delivery";
        }

        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(total);
        order.setPaymentMethod(paymentMethod);
        order.setStatus("Pending");
        order.setOrderDate(new Date());

        order = OrderDAO.saveOrder(order);

        for (Cart cart : cartList) {
            Product product = productDAO.getProductById(cart.getProductId());

            if (product != null) {
                OrderItem item = new OrderItem();
                item.setOrderId(order.getId());
                item.setItemName(product.getName());
                item.setPrice((int) Math.round(product.getPrice()));
                item.setQuantity(cart.getQuantity());

                OrderItemDAO.saveOrderItem(item);
            }
        }

        CartDAO.clearCartByUserId(user.getId());

        response.sendRedirect("success.jsp");
    }
}