package com.musclecraving.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.OrderItemDAO;
import com.musclecraving.model.OrderItem;
import com.musclecraving.model.User;

@WebServlet("/AdminOrderDetailsServlet")
public class AdminOrderDetailsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // security check
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        int orderId = Integer.parseInt(request.getParameter("orderId"));

        List<OrderItem> items = OrderItemDAO.getItemsByOrderId(orderId);

        request.setAttribute("items", items);
        request.setAttribute("orderId", orderId);

        request.getRequestDispatcher("adminOrderDetails.jsp").forward(request, response);
    }
}