package com.musclecraving.controller;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.musclecraving.dao.UserDAO;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(
                request.getParameter("id"));

        UserDAO dao = new UserDAO();

        dao.deleteUser(id);

        response.sendRedirect(
                request.getContextPath()
                + "/ViewUsersServlet");
    }
}