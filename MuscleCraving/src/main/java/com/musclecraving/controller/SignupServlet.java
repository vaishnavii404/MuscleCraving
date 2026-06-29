package com.musclecraving.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.musclecraving.dao.UserDAO;
import com.musclecraving.model.User;

@WebServlet("/register")
public class SignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username").trim();;
        String email = request.getParameter("email").trim();;
        String password = request.getParameter("password").trim();;

        User user = new User();
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole("user");

        UserDAO dao = new UserDAO();

        if (dao.saveUser(user)) {
            response.sendRedirect("login.jsp");
        } else {
            response.getWriter().println("Signup Failed!");
        }
    }
}