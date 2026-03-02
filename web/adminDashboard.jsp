

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.oceanview.model.*" %>
<%@ page import="com.oceanview.dao.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>


<%
 User user = (User) session.getAttribute("user");
    if(user == null || !"admin".equalsIgnoreCase(user.getRole())){
        response.sendRedirect("login.jsp");
        return;
    }

    UserDAO userDAO = new UserDAO();
    RoomDAO roomDAO = new RoomDAO();
    ReservationDAO reservationDAO = new ReservationDAO();
    PaymentDAO paymentDAO = new PaymentDAO();

    int totalRooms = roomDAO.getTotalRooms();
    int totalReservations = reservationDAO.getTotalReservations();
    int totalCustomers = userDAO.getTotalCustomers();
    double totalRevenue = paymentDAO.getTotalRevenue();

    List<Reservation> latestReservations = reservationDAO.getLatestReservations();
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Segoe UI', sans-serif; background:#f5f5f5; }
        .sidebar { width: 220px; position: fixed; top:0; left:0; height:100%; background:#1e272e; padding-top:20px; }
        .sidebar a { display:block; color:#ccc; padding:12px; text-decoration:none; }
        .sidebar a:hover, .sidebar a.active { background:#00b4d8; color:#fff; }
        .content { margin-left:220px; padding:30px; }
        .card { border-radius:10px; box-shadow:0 3px 10px rgba(0,0,0,0.1); }
        .table th, .table td { vertical-align: middle !important; }
    </style>
</head>
<body>

<div class="sidebar">
    <h4 class="text-white text-center mb-4">🏨 Admin Panel</h4>
    <a href="adminDashboard.jsp" class="active">🏠 Dashboard Overview</a>
    <a href="manageRooms.jsp">🛏 Manage Rooms</a>
    <a href="manageReservations.jsp">📅 Manage Reservations</a>
    <a href="manageCustomers.jsp">👤 Manage Customers</a>
    <a href="manageStaff.jsp">👨‍💼 Manage Staff</a>
    <a href="reports.jsp">📊 Reports & Analytics</a>
    <a href="revenueReport.jsp">💰 Revenue Report</a>
    <a href="systemSettings.jsp">⚙ System Settings</a>
    <a href="logout.jsp">🚪 Logout</a>
</div>

<div class="content">

    <h3>Welcome, <%= user.getUsername() %> 👋</h3>
    <hr>

    <!-- Top Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-3">
            <div class="card text-center p-3">
                <h6>Total Rooms</h6>
                <h2><%= totalRooms %></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3">
                <h6>Total Reservations</h6>
                <h2><%= totalReservations %></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3">
                <h6>Total Customers</h6>
                <h2><%= totalCustomers %></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3">
                <h6>Total Revenue</h6>
                <h2>$ <%= totalRevenue %></h2>
            </div>
        </div>
    </div>

    <!-- Recent Reservations Table -->
    <div class="card p-3">
        <h5>Recent Reservations</h5>
        <div class="table-responsive">
            <table class="table table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Customer Name</th>
                        <th>Room Type</th>
                        <th>Check-in</th>
                        <th>Check-out</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(Reservation r : latestReservations){ %>
                        <tr>
                            <td><%= r.getReservationId() %></td>
                            <td><%= r.getGuestName() %></td>
                            <td><%= r.getRoomType() %></td>
                            <td><%= sdf.format(r.getCheckinDate()) %></td>
                            <td><%= sdf.format(r.getCheckoutDate()) %></td>
                            <td><%= r.getStatus() %></td>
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