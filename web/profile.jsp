<%@ page import="com.oceanview.model.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
User user = (User) session.getAttribute("user");
if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Profile - Ocean View Resort</title>
    <link rel="stylesheet" href="../vendors/styles/core.css">
    <link rel="stylesheet" href="../vendors/styles/style.css">
    <style>
        body { font-family: Arial, sans-serif; margin:0; padding:0; background:#f5f5f5; }
        .sidebar { width: 220px; background: #1e272e; position: fixed; height: 100%; padding-top:20px; }
        .sidebar a { display:block; color:white; padding:12px; text-decoration:none; font-size:15px; }
        .sidebar a:hover { background:#485460; }
        .content { margin-left:240px; padding:20px; }
        .profile-card { background:white; padding:30px; border-radius:10px; box-shadow:0 3px 10px rgba(0,0,0,0.1); text-align:center; max-width:400px; margin:auto; }
        .profile-card img { width:120px; height:120px; border-radius:50%; margin-bottom:15px; }
        .profile-card h2 { margin:5px 0; }
        .profile-card p { margin:5px 0; color:#555; }
    </style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <a href="userDashboard.jsp">🏠 Dashboard</a>
    <a href="bookRoom.jsp">🛏 Book Room</a>
    <a href="myReservations.jsp">📅 My Reservations</a>
    <a href="paymentHistory.jsp">💳 Payment History</a>
    <a href="profile.jsp">👤 Profile</a>
    <a href="logout.jsp">🚪 Logout</a>
</div>

<!-- Main Content -->
<div class="content">
    <h2>My Profile</h2>
    <hr>
    <div class="profile-card">
        <img src="../images/default-profile.png" alt="Profile Picture">
        <h2><%= user.getUsername() %></h2>
        <p><strong>Email:</strong> <%= user.getEmail() %></p>
        
        <div class="qr">
        <h4>Your QR Code</h4>
        <img src="QRCodeServlet" width="150" height="150">
    </div>
        
    </div>
</div>

</body>
</html>