<%-- 
    Document   : booking
    Updated on : Mar 2, 2026
    Author     : LKProfessionals
--%>

<%@ page import="com.oceanview.dao.*,com.oceanview.model.*" %>
<%@ page session="true" %>

<%
    // Ensure user is logged in
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Room Booking - Ocean View Resort</title>
    <link rel="stylesheet" href="../vendors/styles/style.css">
    <script>
        // Enforce max 3 days stay
        function setCheckoutLimit() {
            const checkinInput = document.getElementById('checkin');
            const checkoutInput = document.getElementById('checkout');

            checkinInput.addEventListener('change', function() {
                const checkinDate = new Date(this.value);
                const maxCheckout = new Date(checkinDate);
                maxCheckout.setDate(maxCheckout.getDate() + 3); // max 3 days

                let month = '' + (maxCheckout.getMonth() + 1);
                let day = '' + maxCheckout.getDate();
                const year = maxCheckout.getFullYear();

                if (month.length < 2) month = '0' + month;
                if (day.length < 2) day = '0' + day;

                checkoutInput.value = '';
                checkoutInput.min = this.value;
                checkoutInput.max = `${year}-${month}-${day}`;
            });
        }

        window.onload = setCheckoutLimit;
    </script>
</head>
<body>

<h2>Reserve Your Room (Max 3 Days)</h2>

<form action="../BookingServlet" method="post">

    <input type="hidden" name="userId" value="<%= user.getId() %>">
    <input type="hidden" name="guestName" value="<%= user.getUsername() %>">

    <label>Select Room:</label>
    <select name="roomType" required>
        <%= RoomDAO.getAvailableRoomsDropdown() %>
    </select>
    <br><br>

    <label>Address:</label>
    <input type="text" name="address" placeholder="Your address" required>
    <br><br>

    <label>Contact Number:</label>
    <input type="text" name="contact" placeholder="Your contact number" required>
    <br><br>

    <label>Check-In Date:</label>
    <input type="date" name="checkin" id="checkin" required>
    <br><br>

    <label>Check-Out Date:</label>
    <input type="date" name="checkout" id="checkout" required>
    <br><br>

    <input type="submit" value="Reserve Room">

</form>

<br>
<a href="userDashboard.jsp">Back to Dashboard</a>

</body>
</html>