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
    <script src="https://cdn.jsdelivr.net/npm/apexcharts"></script>
    <style>
        body { font-family:'Segoe UI', sans-serif; background:#f0f2f5; }
        .sidebar {
            width: 220px;
            position: fixed; top:0; left:0; height:100%;
            background:#1e272e; padding-top:20px;
        }
        .sidebar a { display:block; color:#ccc; padding:12px 20px; text-decoration:none; transition:0.3s; }
        .sidebar a:hover, .sidebar a.active { background:#00b4d8; color:#fff; }
        .content { margin-left:220px; padding:30px; }
        .card { border-radius:50px; box-shadow:0 4px 15px rgba(0,0,0,0.1); }
        .table th, .table td { vertical-align: middle !important; }
        .report-card { height:400px; display:flex; flex-direction:column; justify-content:center; align-items:center; }
        .system-card { height:150px; display:flex; flex-direction:column; justify-content:center; align-items:center; text-align:center; }
    </style>
</head>
<body>

<div class="sidebar">
    <h4 class="text-white text-center mb-4">🏨 Admin Panel</h4>
    <a href="adminDashboard.jsp" class="active">🏠 Dashboard Overview</a>
    <a href="#rooms">🛏 Total Rooms</a>
    <a href="#reservations">📅 Total Reservations</a>
    <a href="#customers">👤 Total Customers</a>
    <a href="#staff">👨‍💼 Total Staff</a>
    <a href="#reports">📊 Reports & Analytics</a>
    <a href="#system">⚙ System Settings</a>
    <a href="logout.jsp">🚪 Logout</a>
</div>

<div class="content">

    <h3>Welcome, <%= user.getUsername() %> 👋</h3>
    <hr>

    <!-- Top Metrics Cards -->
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

    <!-- Reports & Charts Section -->
    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="card report-card p-3">
                <h6>Monthly Reservations</h6>
                <div id="monthlyReservationsChart" style="height:180px;"></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card report-card p-3">
                <h6>Revenue Per Month</h6>
                <div id="revenueChart" style="height:180px;"></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card report-card p-3">
                <h6>Room Occupancy Rate</h6>
                <div id="occupancyChart" style="height:180px;"></div>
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
                
                

<script>
function setTheme(mode) {
    if(mode === 'dark'){
        document.body.style.backgroundColor = "#121212";
        document.body.style.color = "white";
        localStorage.setItem("theme", "dark");
    } else {
        document.body.style.backgroundColor = "#f5f5f5";
        document.body.style.color = "black";
        localStorage.setItem("theme", "light");
    }
}

// Load saved theme
window.onload = function() {
    const savedTheme = localStorage.getItem("theme");
    if(savedTheme){
        setTheme(savedTheme);
    }
}
</script>                
<!-- System Settings Section -->
<div class="card p-4 mb-4" id="system">
    <h4 class="mb-4">⚙ System Settings</h4>

    <form action="UpdateSystemSettingsServlet" method="post">

        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">Resort Name</label>
                <input type="text" name="resortName" class="form-control" value="Ocean View Resort">
            </div>

            <div class="col-md-6 mb-3">
                <label class="form-label">Contact Email</label>
                <input type="email" name="contactEmail" class="form-control" value="info@oceanview.com">
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">Contact Phone</label>
                <input type="text" name="contactPhone" class="form-control" value="+94 77 123 4567">
            </div>

            <div class="col-md-6 mb-3">
                <label class="form-label">Admin Password</label>
                <input type="password" name="adminPassword" class="form-control" placeholder="Enter new password">
            </div>
        </div>

        <hr>

        <!-- Theme Toggle -->
        <div class="mb-3">
            <label class="form-label">Theme Mode</label><br>

            <button type="button" class="btn btn-outline-dark me-2" onclick="setTheme('light')">
                ☀ Light Mode
            </button>

            <button type="button" class="btn btn-outline-secondary" onclick="setTheme('dark')">
                🌙 Dark Mode
            </button>
        </div>

        <button type="submit" class="btn btn-success">
            💾 Save Settings
        </button>

    </form>
</div>

<!-- Toast Container -->
<div class="position-fixed top-0 end-0 p-3" style="z-index: 9999">
    
    <!-- Success Toast -->
    <div id="successToast" class="toast align-items-center text-white bg-success border-0" role="alert">
        <div class="d-flex">
            <div class="toast-body">
                ✅ Settings updated successfully!
            </div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>

    <!-- Error Toast -->
    <div id="errorToast" class="toast align-items-center text-white bg-danger border-0" role="alert">
        <div class="d-flex">
            <div class="toast-body">
                ❌ Something went wrong! Try again.
            </div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>

</div>

<script>
window.onload = function() {

    const urlParams = new URLSearchParams(window.location.search);

    if(urlParams.get('success') === '1'){
        var successToast = new bootstrap.Toast(document.getElementById('successToast'));
        successToast.show();
    }

    if(urlParams.get('error') === '1'){
        var errorToast = new bootstrap.Toast(document.getElementById('errorToast'));
        errorToast.show();
    }

};
</script>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // ApexCharts placeholders
    var options1 = {
        chart: { type: 'bar', height: 250 },
        series: [{ name: 'Reservations', data: [5,10,8,12,15,9,7,10,6,8,11,14] }],
        xaxis: { categories: ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'] }
    };
    var chart1 = new ApexCharts(document.querySelector("#monthlyReservationsChart"), options1);
    chart1.render();

    var options2 = {
        chart: { type: 'line', height: 250 },
        series: [{ name: 'Revenue', data: [1200,1800,1500,2200,3000,2500,1900,2700,2300,2800,3100,3500] }],
        xaxis: { categories: ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'] }
    };
    var chart2 = new ApexCharts(document.querySelector("#revenueChart"), options2);
    chart2.render();

    var options3 = {
    chart: { type: 'donut', height: 250 },
    series: [70,30],
    labels: ['Occupied','Available']
    };
    var chart3 = new ApexCharts(document.querySelector("#occupancyChart"), options3);
    chart3.render();
</script>
</body>
</html>