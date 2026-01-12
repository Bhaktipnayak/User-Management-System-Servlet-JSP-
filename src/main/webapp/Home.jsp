<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="css/style.css">
    <title>My Profile</title>
    <style>
        table { width: 100%; text-align: left; border-collapse: collapse; }
        td { padding: 10px; border-bottom: 1px solid #eee; }
        .label { font-weight: bold; color: #666; width: 40%; }
    </style>
</head>
<body>
    <div class="card" style="max-width: 500px;">
        <%
            UserBean ub = (UserBean)application.getAttribute("UserBean");
            if(ub == null) { 
                response.sendRedirect("register.jsp"); 
            } else {
        %>
        <h2>Account Details</h2>
        <table>
            <tr><td class="label">Full Name</td><td><%= ub.getU_fname() + " " + ub.getU_lname() %></td></tr>
            <tr><td class="label">Username</td><td><%= ub.getU_name() %></td></tr>
            <tr><td class="label">Email</td><td><%= ub.getU_mail() %></td></tr>
            <tr><td class="label">Phone</td><td><%= ub.getU_phone() %></td></tr>
        </table>
        <br>
        <div style="display: flex; gap: 10px;">
            <a href="edit" class="btn">Edit</a>
            <a href="INDEX.html" class="btn" style="background:#6c757d">Back to Login</a>
        </div>
        <% } %>
    </div>
</body>
</html>