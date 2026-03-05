
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.oceanview.model.*" %>
<%@ page import="com.oceanview.dao.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
User user = (User) session.getAttribute("user");
if(user == null || !"receptionist".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("../login.jsp");
    return;
}

ReservationDAO dao = new ReservationDAO();
List<Reservation> reservations = dao.getAllReservations();
if(reservations == null) reservations = new ArrayList<>();
SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

// For popup messages
String msg = request.getParameter("msg");
String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<title>Receptionist Dashboard | Ocean View Resort</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

<style>
body { font-family:'Segoe UI', sans-serif; background:#f0f2f5; }
.sidebar { width:250px; position:fixed; height:100%; background:#343a40; color:white; padding-top:20px;}
.sidebar a { display:block; color:white; padding:12px 20px; text-decoration:none;}
.sidebar a:hover, .sidebar a.active { background:#0d6efd; color:white;}
.content { margin-left:250px; padding:20px; }
.table th, .table td { vertical-align:middle; }
</style>

<script>
function confirmDelete(id){
    if(confirm("Are you sure you want to delete this reservation?")){
        window.location.href='DeleteReservationServlet?id=' + id;
    }
}
</script>
</head>
<body>

<div class="sidebar">
    <h4 class="text-center">🏨 Reception Desk</h4>
    <a href="receptionistDashboard.jsp" class="active">🏠 Dashboard</a>
    <a href="#" data-bs-toggle="modal" data-bs-target="#addReservationModal">📅 New Reservation</a>
    <a href="#reservationsTable">📋 View Reservations</a>
    <a href="#">🛎 Check-in Guest</a>
    <a href="#">🚪 Check-out Guest</a>
    <a href="#">🛏 Room Availability</a>
     <a href="help.jsp">🛏 Help</a>
    <a href="logout.jsp">🚪 Logout</a>
</div>

<div class="content">

<h3>Welcome, <%= user.getUsername() %> (Receptionist)</h3>
<hr>

<!-- Popup Alerts -->
<% if(msg != null){ %>
<div class="alert alert-success alert-dismissible fade show" role="alert">
    <%= msg %>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
<% } %>
<% if(error != null){ %>
<div class="alert alert-danger alert-dismissible fade show" role="alert">
    <%= error %>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
<% } %>

<!-- Reservations Table -->
<div id="reservationsTable" class="card shadow-sm p-3 mb-4 bg-white rounded">
<h5>Reservations</h5>
<div class="table-responsive">
<table class="table table-hover">
<thead>
<tr>
<th>ID</th>
<th>Guest Name</th>
<th>Room Type</th>
<th>Check-in</th>
<th>Check-out</th>
<th>Status</th>
<th>Actions</th>
</tr>
</thead>
<tbody>
<% for(Reservation r : reservations){ %>
<tr>
<td><%= r.getReservationId() %></td>
<td><%= r.getGuestName() %></td>
<td><%= r.getRoomType() %></td>
<td><%= sdf.format(r.getCheckinDate()) %></td>
<td><%= sdf.format(r.getCheckoutDate()) %></td>
<td><%= r.getStatus() %></td>
<td>
<button class="btn btn-sm btn-primary" 
        data-bs-toggle="modal" 
        data-bs-target="#editReservationModal<%= r.getReservationId() %>">
<i class="bi bi-pencil"></i></button>
<button class="btn btn-sm btn-danger" 
        onclick="confirmDelete(<%= r.getReservationId() %>)">
<i class="bi bi-trash"></i></button>
</td>
</tr>

<!-- Edit Modal -->
<div class="modal fade" id="editReservationModal<%= r.getReservationId() %>" tabindex="-1">
<div class="modal-dialog">
<div class="modal-content">
<form action="UpdateReservationServlet" method="post">
<div class="modal-header">
<h5 class="modal-title">Edit Reservation</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body">
<input type="hidden" name="reservationId" value="<%= r.getReservationId() %>">
<div class="mb-3"><label>Guest Name</label>
<input type="text" name="guestName" class="form-control" value="<%= r.getGuestName() %>" required></div>
<div class="mb-3"><label>Room Type</label>
<input type="text" name="roomType" class="form-control" value="<%= r.getRoomType() %>" required></div>
<div class="mb-3"><label>Check-in Date</label>
<input type="date" name="checkinDate" class="form-control" value="<%= sdf.format(r.getCheckinDate()) %>" required></div>
<div class="mb-3"><label>Check-out Date</label>
<input type="date" name="checkoutDate" class="form-control" value="<%= sdf.format(r.getCheckoutDate()) %>" required></div>
<div class="mb-3"><label>Status</label>
<select name="status" class="form-control">
<option value="Confirmed" <%= "Confirmed".equals(r.getStatus()) ? "selected" : "" %>>Confirmed</option>
<option value="Checked-In" <%= "Checked-In".equals(r.getStatus()) ? "selected" : "" %>>Checked-In</option>
<option value="Cancelled" <%= "Cancelled".equals(r.getStatus()) ? "selected" : "" %>>Cancelled</option>
</select>
</div>
</div>
<div class="modal-footer">
<button type="submit" class="btn btn-success">Update</button>
<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
</div>
</form>
</div>
</div>
</div>

<% } %>
</tbody>
</table>
</div>
</div>

<!-- Add Reservation Modal -->
<div class="modal fade" id="addReservationModal" tabindex="-1">
<div class="modal-dialog">
<div class="modal-content">
<form action="AddReservationServlet" method="post">
<div class="modal-header">
<h5 class="modal-title">Add New Reservation</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body">
<div class="mb-3"><label>Guest Name</label>
<input type="text" name="guestName" class="form-control" required></div>
<div class="mb-3"><label>Room Type</label>
<input type="text" name="roomType" class="form-control" required></div>
<div class="mb-3"><label>Check-in Date</label>
<input type="date" name="checkinDate" class="form-control" required></div>
<div class="mb-3"><label>Check-out Date</label>
<input type="date" name="checkoutDate" class="form-control" required></div>
<div class="mb-3"><label>Status</label>
<select name="status" class="form-control">
<option value="Confirmed">Confirmed</option>
<option value="Checked-In">Checked-In</option>
<option value="Cancelled">Cancelled</option>
</select>
</div>
</div>
<div class="modal-footer">
<button type="submit" class="btn btn-primary">Add</button>
<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
</div>
</form>
</div>
</div>
</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>