package com.oceanview.controller;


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
 */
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
}