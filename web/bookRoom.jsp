<%-- 
    Document   : bookRoom
    Created on : Mar 2, 2026, 7:56:31 PM
    Author     : LKProfessionals
--%>

<%@ page import="com.oceanview.model.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
User user = (User) session.getAttribute("user");
if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
LocalDate today = LocalDate.now();
LocalTime now = LocalTime.now();
DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm:ss");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Book Room - Ocean View Resort</title>
    <link rel="stylesheet" href="../vendors/styles/core.css">
    <link rel="stylesheet" href="../vendors/styles/style.css">
    <style>
        body { font-family: Arial, sans-serif; margin:0; padding:0; background:#f5f5f5; }
        .sidebar { width: 220px; background: #1e272e; position: fixed; height: 100%; padding-top:20px; }
        .sidebar a { display:block; color:white; padding:12px; text-decoration:none; font-size:15px; }
        .sidebar a:hover { background:#485460; }
        .content { margin-left:240px; padding:20px; }
        .header { display:flex; justify-content:space-between; align-items:center; margin-bottom:20px; flex-wrap:wrap; }
        .header h2 { margin:0; }
        .header .clock { font-size:16px; color:#555; }
        .booking-card { background:white; padding:30px; border-radius:10px; box-shadow:0 3px 10px rgba(0,0,0,0.1); max-width:600px; margin:auto; }
        .booking-card h2 { text-align:center; margin-bottom:20px; }
        .booking-card label { display:block; margin:10px 0 5px; }
        .booking-card input, .booking-card select { width:100%; padding:8px; border-radius:5px; border:1px solid #ccc; }
        .booking-card button { margin-top:15px; padding:10px 15px; border:none; border-radius:5px; background:#1e90ff; color:white; cursor:pointer; width:100%; }
        .datetime { text-align:center; margin-bottom:20px; color:#555; }
    </style>
    <script>
        function updateClock() {
            const clock = document.getElementById('clock');
            const now = new Date();
            clock.textContent = now.toLocaleTimeString();
        }
        setInterval(updateClock, 1000);
        window.onload = updateClock;
    </script>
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
    <div class="header">
        <h2>Book a Room</h2>
        <div class="clock">Current Time: <span id="clock"></span></div>
    </div>

    <div class="booking-card">
        <div class="datetime">
            <p><strong>Today:</strong> <%= today %></p>
        </div>
        <form action="BookingServlet" method="post">
            
            <label for="roomType">Room Type:</label>
            <select name="roomType" id="roomType">
                <option value="Single">Single</option>
                <option value="Double">Double</option>
                <option value="Suite">Suite</option>
            </select>

            <label for="checkinDate">Check-in Date:</label>
            <input type="date" name="checkinDate" id="checkinDate" min="<%= today %>" required>

            <label for="checkoutDate">Check-out Date:</label>
            <input type="date" name="checkoutDate" id="checkoutDate" min="<%= today %>" required>

            <button type="submit">Book Now</button>
        </form>
    </div>
</div>

</body>
</html>