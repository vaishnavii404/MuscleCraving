package com.musclecraving.filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

import com.musclecraving.model.User;

@WebFilter({
    "/DashboardServlet",
    "/AdminOrdersServlet",
    "/AdminOrderDetailsServlet",
    "/ViewProductsServlet",
    "/AddProductServlet",
    "/EditProductServlet",
    "/UpdateProductServlet",
    "/DeleteProductServlet",
    "/ViewUsersServlet",
    "/DeleteUserServlet",
    "/UpdateOrderStatusServlet",
    "/adminDashboard.jsp",
    "/adminProducts.jsp",
    "/adminUsers.jsp",
    "/adminOrderPanel.jsp"
})
public class AdminAuthFilter implements Filter {

    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);

        User user = (session != null)
                ? (User) session.getAttribute("user")
                : null;

        if (user != null &&
            "admin".equalsIgnoreCase(user.getRole())) {

            chain.doFilter(request, response);
        } else {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }
}