/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.oceanview.controller;

import com.oceanview.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/UpdateSystemSettingsServlet")
public class UpdateSystemSettingsServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String resortName = request.getParameter("resortName");
        String contactEmail = request.getParameter("contactEmail");
        String contactPhone = request.getParameter("contactPhone");
        String adminPassword = request.getParameter("adminPassword");

        try (Connection conn = DBConnection.getConnection()) {

            // Update system_settings table (create this table if not exists)
            String sql = "UPDATE system_settings SET resort_name=?, email=?, phone=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, resortName);
            ps.setString(2, contactEmail);
            ps.setString(3, contactPhone);
            ps.executeUpdate();

            // Optional: Update admin password if entered
            if (adminPassword != null && !adminPassword.isEmpty()) {
                String passSql = "UPDATE users SET password=? WHERE role='admin'";
                PreparedStatement ps2 = conn.prepareStatement(passSql);
                ps2.setString(1, adminPassword);
                ps2.executeUpdate();
            }

            response.sendRedirect(request.getContextPath() + "/adminDashboard.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/adminDashboard.jsp?error=1");
        }
    }
}
