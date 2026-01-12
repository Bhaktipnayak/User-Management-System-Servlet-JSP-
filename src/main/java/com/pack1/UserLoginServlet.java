package com.pack1;

import java.io.IOException;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class UserLoginServlet extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
    {
        // 1. Get credentials from INDEX.html
        String uname = req.getParameter("uname");
        String upwd = req.getParameter("upwd");

        // 2. Authenticate using DAO
        UserLoginDAO DAOobj = new UserLoginDAO();
        UserBean ub = DAOobj.checkLogin(uname, upwd);

        if(ub == null)
        {
            // FAILURE: Send back to the wrapper JSP to show the error
            req.setAttribute("msg", "Invalid Login Credentials");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
        else
        {
            // SUCCESS: Setup global session data
            ServletContext context = req.getServletContext();
            context.setAttribute("UserBean", ub);
            
            // Set cookie for first name tracking
            Cookie c = new Cookie("ck1", ub.getU_fname());
            res.addCookie(c);
            
            // Redirect to the Dashboard
            req.getRequestDispatcher("Home.jsp").forward(req, res);
        }
    }
}