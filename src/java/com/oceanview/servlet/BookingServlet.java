/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.oceanview.servlet;

import com.oceanview.util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;

public class BookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int roomId = Integer.parseInt(request.getParameter("roomId"));
        LocalDate checkIn = LocalDate.parse(request.getParameter("checkin"));
        LocalDate checkOut = checkIn.plusDays(3); // 3 days only

        HttpSession session = request.getSession();
        int userId = ((com.oceanview.model.User)session.getAttribute("user")).getId();

        try {
            Connection con = DBConnection.getConnection();

            // Insert reservation
            String sql = "INSERT INTO reservations(user_id, room_id, check_in, check_out, status) VALUES (?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, roomId);
            ps.setDate(3, Date.valueOf(checkIn));
            ps.setDate(4, Date.valueOf(checkOut));
            ps.setString(5, "Reserved");
            ps.executeUpdate();

            // Update room status
            PreparedStatement ps2 = con.prepareStatement("UPDATE rooms SET status='Reserved' WHERE room_id=?");
            ps2.setInt(1, roomId);
            ps2.executeUpdate();

            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect("jsp/userDashboard.jsp");
    }
}
