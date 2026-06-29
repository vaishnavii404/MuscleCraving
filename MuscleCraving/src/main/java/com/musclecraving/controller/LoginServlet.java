package com.musclecraving.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.musclecraving.dao.UserDAO;
import com.musclecraving.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username").trim();
        String password = request.getParameter("password").trim();

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            if ("admin".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect("DashboardServlet");
            } else {
                response.sendRedirect("index.jsp");
            }

        } else {
        	request.setAttribute("error", "Invalid username or password");
        	request.getRequestDispatcher("login.jsp")
        	       .forward(request, response);
        	return;
        }
    }
}