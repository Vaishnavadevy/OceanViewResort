<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>

<html>
<head>

<title>Staff Help Guide | Ocean View Resort</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>

body{
background:#f2f4f7;
font-family:'Segoe UI',sans-serif;
}

.header-box{
background:linear-gradient(135deg,#0d6efd,#0096c7);
color:white;
padding:35px;
border-radius:15px;
margin-bottom:30px;
box-shadow:0 6px 18px rgba(0,0,0,0.15);
}

.help-card{
border:none;
border-radius:18px;
box-shadow:0 4px 12px rgba(0,0,0,0.08);
transition:0.3s;
}

.help-card:hover{
transform:translateY(-5px);
box-shadow:0 10px 25px rgba(0,0,0,0.15);
}

.icon-box{
font-size:30px;
color:#0d6efd;
margin-bottom:10px;
}

.footer-tip{
background:#e7f3ff;
border-left:5px solid #0d6efd;
padding:15px;
border-radius:10px;
}

</style>

</head>

<body>

<div class="container mt-4">

<div class="header-box text-center">
<h2>🏨 Ocean View Resort Reservation System</h2>
<p class="mb-0">Staff Help Guide – How to Use the Reservation System</p>
</div>

<div class="row g-4">

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-right-to-bracket"></i></div>
<h5>1. Login to the System</h5>
<p>Open the login page and enter your username and password provided by the administrator. After successful login, you will be redirected to the system dashboard.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-chart-line"></i></div>
<h5>2. Dashboard Overview</h5>
<p>The dashboard shows important resort information including total rooms, reservations, customers, and revenue statistics.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-calendar-check"></i></div>
<h5>3. Creating a Reservation</h5>
<p>Navigate to the reservations section and click “Add Reservation”. Enter guest details such as name, contact number, room type, and check-in/check-out dates, then save the reservation.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-list"></i></div>
<h5>4. Viewing Reservations</h5>
<p>The dashboard shows recent reservations. Click “View All Reservations” to see the full list of bookings and guest information.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-pen-to-square"></i></div>
<h5>5. Editing Reservation Details</h5>
<p>If a guest needs to change booking information, go to the reservation list and click the edit button to update the reservation details.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-trash"></i></div>
<h5>6. Cancel or Delete Reservation</h5>
<p>If a guest cancels their booking, staff can delete or cancel the reservation from the reservation list.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-credit-card"></i></div>
<h5>7. Payment Management</h5>
<p>Staff can record payments by entering the reservation ID, selecting the payment method, and saving the payment details.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-chart-pie"></i></div>
<h5>8. Reports & Analytics</h5>
<p>The system provides charts showing monthly reservations, revenue statistics, and room occupancy rates.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-gear"></i></div>
<h5>9. System Settings</h5>
<p>Administrators can update resort information, contact details, password settings, and theme options.</p>
</div>
</div>

<div class="col-md-6">
<div class="card help-card p-4">
<div class="icon-box"><i class="fa-solid fa-arrow-right-from-bracket"></i></div>
<h5>10. Logout</h5>
<p>After finishing your work, click the logout button to securely exit the system.</p>
</div>
</div>

</div>

<div class="footer-tip mt-4">
<b>Staff Tip:</b> Always double-check guest information and booking dates before confirming a reservation to avoid booking conflicts.
</div>

<div class="text-center mt-4">
<a href="receptionistDashboard.jsp" class="btn btn-primary px-4">⬅ Back to Dashboard</a>
</div>

</div>

</body>
</html>
