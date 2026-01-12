<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | User System</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .profile-table {
            width: 100%;
            margin: 20px 0;
            border-collapse: collapse;
            text-align: left;
        }
        .profile-table td {
            padding: 12px 8px;
            border-bottom: 1px solid #eee;
        }
        .label {
            font-weight: 600;
            color: #555;
            width: 40%;
        }
        .value {
            color: #222;
            word-break: break-all;
        }
        .avatar-circle {
            width: 80px;
            height: 80px;
            background: #6366f1; /* Modern Indigo color */
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 15px;
            text-transform: uppercase;
            box-shadow: 0 4px 10px rgba(99, 102, 241, 0.3);
        }
    </style>
</head>
<body>
    <div class="card" style="max-width: 450px;">
        <%
            // 1. Retrieve the UserBean from ServletContext
            UserBean ub = (UserBean)application.getAttribute("UserBean");
            
            // 2. Security Check: If bean is missing, redirect to login
            if(ub == null) {
                request.setAttribute("msg", "Session Expired. Please Login.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else {
                // Determine display name
                String fn = (String)request.getAttribute("fname");
                if(fn == null) fn = ub.getU_fname();

                // Password Masking Logic
                String pwd = ub.getU_pwd();
                String maskedPwd = (pwd != null && pwd.length() > 2) 
                    ? pwd.charAt(0) + "*".repeat(pwd.length() - 2) + pwd.charAt(pwd.length() - 1)
                    : "***";
        %>
        
        <div class="avatar-circle">
            <%= (fn != null && !fn.isEmpty()) ? fn.substring(0,1) : "U" %>
        </div>
        
        <h2>Welcome, <%= fn %>!</h2>
        <p style="color: #888; font-size: 0.9rem;">Your Account Information</p>

        <table class="profile-table">
            <tr>
                <td class="label">Username</td>
                <td class="value"><%= ub.getU_name() %></td>
            </tr>
            <tr>
                <td class="label">Password</td>
                <td class="value" style="letter-spacing: 2px;"><%= maskedPwd %></td>
            </tr>
            <tr>
                <td class="label">Full Name</td>
                <td class="value"><%= ub.getU_fname() %> <%= ub.getU_lname() %></td>
            </tr>
            <tr>
                <td class="label">Email</td>
                <td class="value"><%= ub.getU_mail() %></td>
            </tr>
            <tr>
                <td class="label">Phone</td>
                <td class="value"><%= ub.getU_phone() %></td>
            </tr>
        </table>
        
        <div style="margin-top: 20px; display: flex; gap: 10px;">
            <a href="edit" class="btn" style="flex: 1;">Edit Profile</a>
            <a href="Home.jsp" class="btn" style="flex: 1; background: #6c757d;">Back Home</a>
        </div>
        
        <div style="margin-top: 20px;">
            <a href="logout" style="color: #dc3545; text-decoration: none; font-size: 0.9rem; font-weight: bold;">Logout Account</a>
        </div>

        <% } %>
    </div>
</body>
</html>