package com.musclecraving.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.musclecraving.dao.OrderDAO;
import com.musclecraving.model.Order;
import com.musclecraving.model.User;

@WebServlet("/AdminOrdersServlet")
public class AdminOrdersServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // SECURITY CHECK
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Order> orders = OrderDAO.getAllOrders();

        request.setAttribute("orders", orders);

        request.getRequestDispatcher("adminOrderPanel.jsp").forward(request, response);
    }
}