package com.musclecraving.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.OrderDAO;
import com.musclecraving.dao.UserDAO;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        long totalOrders =
                OrderDAO.getTotalOrders();

        long pendingOrders =
                OrderDAO.getPendingOrders();

        long revenue =
                OrderDAO.getTotalRevenue();

        UserDAO userDAO = new UserDAO();

        long totalUsers =
                userDAO.getTotalUsers();

        request.setAttribute(
                "totalOrders",
                totalOrders);

        request.setAttribute(
                "pendingOrders",
                pendingOrders);

        request.setAttribute(
                "revenue",
                revenue);

        request.setAttribute(
                "totalUsers",
                totalUsers);

        request.getRequestDispatcher(
                "adminDashboard.jsp")
                .forward(request, response);
    }
}