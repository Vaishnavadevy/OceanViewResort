<%-- 
    Document   : myReservations
    Created on : Mar 2, 2026, 8:19:09 PM
    Author     : LKProfessionals
--%>

<%@ page import="com.oceanview.model.*" %>
<%@ page import="com.oceanview.dao.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
User user = (User) session.getAttribute("user");
if(user == null){
    response.sendRedirect("login.jsp");
    return;
}

ReservationDAO reservationDAO = new ReservationDAO();
List<Reservation> reservations = reservationDAO.getUserReservations(user.getId());
if(reservations == null) reservations = new ArrayList<>();

SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>

<!DOCTYPE html>
<html>
<head>
<title>My Reservations</title>
<style>
body { font-family: Arial; margin:0; background:#f5f5f5; }
.sidebar { width:220px; background:#1e272e; position:fixed; height:100%; padding-top:20px; }
.sidebar a { display:block; color:white; padding:12px; text-decoration:none; }
.sidebar a:hover { background:#485460; }
.content { margin-left:240px; padding:20px; }
table { width:100%; background:white; border-collapse: collapse; }
th, td { padding:10px; text-align:center; border-bottom:1px solid #ddd; }
th { background:#1e272e; color:white; }
</style>
</head>
<body>

<div class="sidebar">
    <a href="userDashboard.jsp">🏠 Dashboard</a>
    <a href="bookRoom.jsp">🛏 Book Room</a>
    <a href="myReservations.jsp">📅 My Reservations</a>
    <a href="paymentHistory.jsp">💳 Payment History</a>
    <a href="profile.jsp">👤 Profile</a>
    <a href="logout.jsp">🚪 Logout</a>
</div>

<div class="content">
<h2>My Reservations</h2>

<table>
<tr>
    <th>ID</th>
    <th>Room Type</th>
    <th>Check-in</th>
    <th>Check-out</th>
    <th>Status</th>
</tr>

<% for(Reservation r : reservations){ %>
<tr>
    <td><%= r.getReservationId() %></td>
    <td><%= r.getRoomType() %></td>
    <td><%= r.getCheckinDate()!=null ? sdf.format(r.getCheckinDate()) : "-" %></td>
    <td><%= r.getCheckoutDate()!=null ? sdf.format(r.getCheckoutDate()) : "-" %></td>
    <td><%= r.getStatus() %></td>
</tr>
<% } %>

</table>
</div>

</body>
</html>