<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="css/style.css">
    <title>Edit Profile</title>
</head>
<body>
    <div class="card">
        <h2>Update Profile</h2>
        <% UserBean ub = (UserBean)application.getAttribute("UserBean"); %>
        <form action="update" method="post">
            <input type="hidden" name="u_name" value="<%= ub.getU_name() %>">
            
            <label>First Name</label>
            <input type="text" name="f_name" value="<%= ub.getU_fname() %>">
            
            <label>Last Name</label>
            <input type="text" name="L_name" value="<%= ub.getU_lname() %>">
            
            <label>Email</label>
            <input type="email" name="mail_id" value="<%= ub.getU_mail() %>">
            
            <label>Phone</label>
            <input type="text" name="phn_no" value="<%= ub.getU_phone() %>">
            
            <input type="submit" value="Save Changes">
        </form>
        <br>
        <a href="view" style="color: #666; text-decoration:none;">Cancel</a>
    </div>
</body>
</html>