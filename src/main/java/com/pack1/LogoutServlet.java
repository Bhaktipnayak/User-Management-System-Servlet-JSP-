package com.pack1;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        
        // 1. Clear the ServletContext attribute (Global data)
        req.getServletContext().removeAttribute("UserBean");

        // 2. Invalidate Cookies
        Cookie[] cookies = req.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("ck1".equals(c.getName())) {
                    c.setMaxAge(0); // Set age to 0 to delete it
                    res.addCookie(c);
                }
            }
        }

        // 3. Inform the user and redirect to register/login page
        req.setAttribute("msg", "Logged out successfully!");
        req.getRequestDispatcher("register.jsp").forward(req, res);
    }
}