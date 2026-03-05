/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.oceanview.dao;

import com.oceanview.model.Payment;
import com.oceanview.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PaymentDAO {

    public boolean addPayment(int reservationId, int userId, double amount, String method) {

        String sql = "INSERT INTO payments (reservation_id, user_id, amount, payment_date, payment_method) VALUES (?, ?, ?, CURDATE(), ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, reservationId);
            ps.setInt(2, userId);
            ps.setDouble(3, amount);
            ps.setString(4, method);

            ps.executeUpdate();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Payment> getUserPayments(int userId) {

        List<Payment> list = new ArrayList<>();
        String sql = "SELECT * FROM payments WHERE user_id=? ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Payment p = new Payment();
                p.setId(rs.getInt("id"));
                p.setReservationId(rs.getInt("reservation_id"));
                p.setAmount(rs.getDouble("amount"));
                p.setPaymentDate(rs.getDate("payment_date").toLocalDate());
                p.setPaymentMethod(rs.getString("payment_method"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

     // New method to get total revenue
    public double getTotalRevenue() {
        double total = 0.0;
        String sql = "SELECT SUM(amount) AS totalRevenue FROM payments";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                total = rs.getDouble("totalRevenue");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }

}