package com.pack1;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/reg")
public class UserRegistrationServlet extends HttpServlet 
{
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
    {
        // 1. Capture data from the Registration Form
        UserBean bean = new UserBean();
        bean.setU_name(req.getParameter("uname"));
        bean.setU_pwd(req.getParameter("upwd"));
        bean.setU_fname(req.getParameter("ufname"));
        bean.setU_lname(req.getParameter("ulname"));
        bean.setU_mail(req.getParameter("umail"));
        bean.setU_phone(req.getParameter("uphone"));

        // 2. Interact with Database via DAO
        int r = new UserRegisterDAO().addData(bean);

        // 3. Logic for Navigation and Messaging
        if(r == 0)
        {
            // If registration fails, stay on the 6-field registration page
            req.setAttribute("msg", "Registration Failed! Please try again.");
            
            /* CRITICAL FIX: 
               Change "CreateAccount.jsp" to the actual name of your registration form.
               If your file is register.html, use: "register.html"
            */
            req.getRequestDispatcher("register.html").forward(req, res);
        }
        else
        {
            // If registration succeeds, go to the Login Wrapper (register.jsp)
            req.setAttribute("msg", "Registration Success! Please Login.");
            
            // This is your JSP that contains the jsp:include for index.html
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
}