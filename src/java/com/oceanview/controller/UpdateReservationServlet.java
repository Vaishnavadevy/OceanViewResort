/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.oceanview.controller;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.model.Reservation;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;


/**
 *
 * @author LKProfessionals
 */
@WebServlet("/UpdateReservationServlet")
public class UpdateReservationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Reservation r = new Reservation();
        r.setReservationId(Integer.parseInt(req.getParameter("reservationId")));
        r.setGuestName(req.getParameter("guestName"));
        r.setRoomType(req.getParameter("roomType"));
        r.setCheckinDate(Date.valueOf(req.getParameter("checkinDate")));
        r.setCheckoutDate(Date.valueOf(req.getParameter("checkoutDate")));
        r.setStatus(req.getParameter("status"));

        boolean success = new ReservationDAO().updateReservation(r);
        if(success) resp.sendRedirect("receptionistDashboard.jsp?msg=Reservation Updated Successfully");
        else resp.sendRedirect("receptionistDashboard.jsp?error=Failed to Update Reservation");
    }
}
