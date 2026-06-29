package com.musclecraving.filter;

import java.io.IOException;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

import com.musclecraving.model.User;

@WebFilter({
    "/adminDashboard.jsp",
    "/adminOrderPanel.jsp",
    "/adminOrderDetails.jsp",
    "/adminProducts.jsp",
    "/adminUsers.jsp",
    "/addProduct.jsp",
    "/editProduct.jsp"
})
public class AdminJspFilter implements Filter {

    @Override
    public void doFilter(
            ServletRequest request,
            ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req =
                (HttpServletRequest) request;

        HttpServletResponse res =
                (HttpServletResponse) response;

        HttpSession session =
                req.getSession(false);

        User user = null;

        if(session != null) {
            user = (User) session.getAttribute("user");
        }

        if(user != null &&
           "admin".equalsIgnoreCase(user.getRole())) {

            chain.doFilter(request, response);

        } else {

            res.sendRedirect(
                req.getContextPath() + "/login.jsp");
        }
    }
}