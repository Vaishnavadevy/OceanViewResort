/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.oceanview.controller;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.model.User;
import com.oceanview.service.BillService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    private ReservationDAO reservationDAO;

    @Override
    public void init() {
        reservationDAO = new ReservationDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user"); // must store User in session after login
        if(user == null){
            response.sendRedirect("login.jsp");
            return;
        }

        String guestName = user.getUsername();
        String address = request.getParameter("address");
        String contact = request.getParameter("contact");
        String roomType = request.getParameter("roomType");

        LocalDate checkin = LocalDate.parse(request.getParameter("checkin"));
        LocalDate checkout = LocalDate.parse(request.getParameter("checkout"));

        // Calculate total bill
        BillService billService = new BillService();
        double totalBill = billService.calculateBill(roomType, checkin, checkout);

        boolean success = reservationDAO.addReservation(
                user.getId(), guestName, address, contact,
                roomType, checkin, checkout, totalBill
        );

        if(success){
            response.sendRedirect("userDashboard.jsp");
        } else {
            response.sendRedirect("error.jsp");
        }
    }
}