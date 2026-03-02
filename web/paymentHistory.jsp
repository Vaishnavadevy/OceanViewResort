<%-- 
    Document   : paymentHistory
    Created on : Mar 2, 2026, 8:17:43 PM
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

PaymentDAO paymentDAO = new PaymentDAO();
List<Payment> payments = paymentDAO.getUserPayments(user.getId());
if(payments == null) payments = new ArrayList<>();

SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment History</title>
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
<h2>Payment History</h2>

<table>
<tr>
    <th>Payment ID</th>
    <th>Reservation ID</th>
    <th>Amount</th>
    <th>Date</th>
    <th>Method</th>
</tr>

<% for(Payment p : payments){ %>
<tr>
    <td><%= p.getId() %></td>
    <td><%= p.getReservationId() %></td>
    <td>$ <%= p.getAmount() %></td>
    <td><%= p.getPaymentDate()!=null ? sdf.format(p.getPaymentDate()) : "-" %></td>
    <td><%= p.getPaymentMethod() %></td>
</tr>
<% } %>

</table>
</div>

</body>
</html>