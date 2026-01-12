<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Status | My App</title>
<link rel="stylesheet" href="css/style.css">
<style>
    body {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        flex-direction: column;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
    }
    .status-banner {
        padding: 12px 25px;
        border-radius: 8px;
        margin-bottom: 20px;
        font-weight: bold;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 400px;
        text-align: center;
    }
    /* Green for registration success, Red for login failure */
    .success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
    .error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
</style>
</head>
<body>

      <%
        // This catches the message set in your Servlets using req.setAttribute("msg", ...)
        String data = (String)request.getAttribute("msg");
        if(data != null && !data.isEmpty()) {
            // Logic to color the box: green if it mentions success/inserted, red otherwise
            String statusClass = (data.toLowerCase().contains("success") || data.toLowerCase().contains("inserted")) 
                                 ? "success" : "error";
      %> 
         <div class="status-banner <%= statusClass %>">
            <%= data %>
         </div>
      <% } %> 

     <jsp:include page="INDEX.html" />

</body>
</html>