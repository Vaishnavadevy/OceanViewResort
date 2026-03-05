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
PaymentDAO paymentDAO = new PaymentDAO();

int active = ReservationDAO.getActiveBookings(user.getId());
int past = reservationDAO.getPastBookings(user.getId());
int upcoming = reservationDAO.getUpcomingBookings(user.getId());
double totalSpent = reservationDAO.getTotalSpent(user.getId());

List<Reservation> reservations = reservationDAO.getUserReservations(user.getId());
if(reservations == null) reservations = new ArrayList<>();

SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>

<!DOCTYPE html>
<html>
<head>
<title>User Dashboard | Ocean View Resort</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: #f4f6f9;
}

.sidebar {
    height: 100vh;
    background: #0d1b2a;
    color: white;
    position: fixed;
    width: 240px;
}

.sidebar h4 {
    padding: 20px;
    text-align: center;
    border-bottom: 1px solid #1b263b;
}

.sidebar a {
    color: #adb5bd;
    display: block;
    padding: 12px 20px;
    text-decoration: none;
    transition: 0.3s;
}

.sidebar a:hover,
.sidebar a.active {
    background: #1b263b;
    color: #ffffff;
    border-left: 4px solid #00b4d8;
}

.content {
    margin-left: 240px;
    padding: 30px;
}

.card-custom {
    border: none;
    border-radius: 15px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

.table thead {
    background-color: #0d1b2a;
    color: white;
}

.navbar-custom {
    background: white;
    box-shadow: 0 2px 10px rgba(0,0,0,0.05);
}
</style>

<script>
function updateClock() {
    const clock = document.getElementById("clock");
    const now = new Date();
    clock.innerHTML = now.toLocaleTimeString();
}
setInterval(updateClock, 1000);
window.onload = updateClock;
</script>

</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <h4>🌊 Ocean View</h4>
    <a href="userDashboard.jsp" class="active">🏠 Dashboard</a>
    <a href="bookRoom.jsp">🛏 Book Room</a>
    <a href="myReservations.jsp">📅 My Reservations</a>
    <a href="paymentHistory.jsp">💳 Payment History</a>
    <a href="profile.jsp">👤 Profile</a>
    <a href="logout.jsp">🚪 Logout</a>
</div>

<!-- Main Content -->
<div class="content">

    <!-- Top Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light navbar-custom mb-4 rounded">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h5">Welcome, <%= user.getUsername() %> 👋</span>
            <div>
                <strong>Current Time:</strong> <span id="clock"></span>
            </div>
        </div>
    </nav>

    <!-- Dashboard Cards -->
    <div class="row g-4 mb-4">

        <div class="col-md-3">
            <div class="card card-custom text-center p-3">
                <h6>Active Bookings</h6>
                <h2 class="text-primary"><%= active %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card card-custom text-center p-3">
                <h6>Upcoming Bookings</h6>
                <h2 class="text-success"><%= upcoming %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card card-custom text-center p-3">
                <h6>Past Bookings</h6>
                <h2 class="text-secondary"><%= past %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card card-custom text-center p-3">
                <h6>Total Spent</h6>
                <h2 class="text-danger">$ <%= totalSpent %></h2>
            </div>
        </div>

    </div>

    <!-- Reservation Table -->
    <div class="card card-custom p-4">
        <h5 class="mb-3">Recent Reservations</h5>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Room Type</th>
                        <th>Check-in</th>
                        <th>Check-out</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                <% for(Reservation r : reservations){ %>
                    <tr>
                        <td><%= r.getReservationId() %></td>
                        <td><%= r.getRoomType() %></td>
                        <td><%= r.getCheckinDate()!=null ? sdf.format(r.getCheckinDate()) : "-" %></td>
                        <td><%= r.getCheckoutDate()!=null ? sdf.format(r.getCheckoutDate()) : "-" %></td>
                        <td>
                            <span class="badge 
                                <%= "Confirmed".equalsIgnoreCase(r.getStatus()) ? "bg-success" :
                                     "Cancelled".equalsIgnoreCase(r.getStatus()) ? "bg-danger" :
                                     "bg-warning text-dark" %>">
                                <%= r.getStatus() %>
                            </span>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>