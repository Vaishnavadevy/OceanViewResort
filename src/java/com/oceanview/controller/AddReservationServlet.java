

package com.oceanview.controller;

import com.oceanview.dao.ReservationDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/AddReservationServlet")
public class AddReservationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session = request.getSession();

            // if admin adds reservation user id can be optional
            Integer userId = (Integer) session.getAttribute("userId");
            if (userId == null) {
                userId = 1; // fallback user
            }

            String guestName = request.getParameter("guestName");
            String roomType = request.getParameter("roomType");

            String checkinStr = request.getParameter("checkinDate");
            String checkoutStr = request.getParameter("checkoutDate");

            LocalDate checkin = LocalDate.parse(checkinStr);
            LocalDate checkout = LocalDate.parse(checkoutStr);

            String status = request.getParameter("status");

            String address = "N/A";
            String contact = "N/A";
            double totalBill = 100; // default bill

            ReservationDAO dao = new ReservationDAO();

            boolean success = dao.addReservation(
                    userId,
                    guestName,
                    address,
                    contact,
                    roomType,
                    checkin,
                    checkout,
                    totalBill
            );

            if (success) {
                response.sendRedirect("receptionistDashboard.jsp?success=1");
            } else {
                response.sendRedirect("receptionistDashboard.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("receptionistDashboard.jsp?error=server");
        }
    }
}







/*package com.oceanview.controller;


import com.oceanview.dao.ReservationDAO;
import com.oceanview.model.Reservation;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 
@WebServlet("/AddReservationServlet")
public class AddReservationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Reservation r = new Reservation();
        r.setGuestName(req.getParameter("guestName"));
        r.setRoomType(req.getParameter("roomType"));
        r.setCheckinDate(Date.valueOf(req.getParameter("checkinDate")));
        r.setCheckoutDate(Date.valueOf(req.getParameter("checkoutDate")));
        r.setStatus(req.getParameter("status"));

        boolean success = new ReservationDAO().addReservation(r);
        if(success) resp.sendRedirect("receptionistDashboard.jsp?msg=Reservation Added Successfully");
        else resp.sendRedirect("receptionistDashboard.jsp?error=Failed to Add Reservation");
    }
}*/