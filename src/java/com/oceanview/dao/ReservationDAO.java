

package com.oceanview.dao;

import com.oceanview.model.Reservation;
import com.oceanview.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;

import java.util.List;        // ✅ REQUIRED
import java.util.ArrayList;   // ✅ REQUIRED
import java.util.Date;

public class ReservationDAO {
    
    
    // Get latest reservations (for Admin Dashboard)
        public List<Reservation> getLatestReservations() {
        List<Reservation> list = new ArrayList<Reservation>();
        String sql = "SELECT r.id, u.name AS customerName, r.room_type, r.checkin_date, r.checkout_date, r.status " +
                     "FROM reservations r " +
                     "JOIN users u ON r.user_id = u.id " +
                     "ORDER BY r.id DESC LIMIT 10";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Reservation r = new Reservation();
                r.setReservationId(rs.getInt("id"));
                r.setGuestName(rs.getString("customerName"));
                r.setRoomType(rs.getString("room_type"));
                r.setCheckinDate(rs.getDate("checkin_date"));
                r.setCheckoutDate(rs.getDate("checkout_date"));
                r.setStatus(rs.getString("status"));
                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Add a reservation
    public boolean addReservation(int userId, String guestName, String address,
                                  String contact, String roomType,
                                  LocalDate checkin, LocalDate checkout,
                                  double totalBill) {
        String sql = "INSERT INTO reservations "
                + "(user_id, guest_name, address, contact_number, room_type, "
                + "checkin_date, checkout_date, total_bill, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'active')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, guestName);
            ps.setString(3, address);
            ps.setString(4, contact);
            ps.setString(5, roomType);
            ps.setDate(6, java.sql.Date.valueOf(checkin));
            ps.setDate(7, java.sql.Date.valueOf(checkout));
            ps.setDouble(8, totalBill);

            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Auto update reservation status
    public void updateReservationStatus() {
        String sql1 = "UPDATE reservations SET status='completed' WHERE checkout_date < CURDATE()";
        String sql2 = "UPDATE reservations SET status='upcoming' WHERE checkin_date > CURDATE()";
        String sql3 = "UPDATE reservations SET status='active' WHERE checkin_date <= CURDATE() AND checkout_date >= CURDATE()";

        try (Connection conn = DBConnection.getConnection()) {
            conn.prepareStatement(sql1).executeUpdate();
            conn.prepareStatement(sql2).executeUpdate();
            conn.prepareStatement(sql3).executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Dashboard Methods
    public static int getActiveBookings(int userId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM reservations WHERE user_id=? AND status='active'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }
    
    
    public List<Reservation> getTodayReservations() {

    List<Reservation> list = new ArrayList<>();
    String sql = "SELECT * FROM reservations WHERE checkin_date = CURDATE()";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Reservation r = new Reservation();
            r.setReservationId(rs.getInt("reservation_id"));
            r.setGuestName(rs.getString("guest_name"));
            r.setRoomType(rs.getString("room_type"));
            r.setCheckinDate(rs.getDate("checkin_date"));
            r.setCheckoutDate(rs.getDate("checkout_date"));
            r.setStatus(rs.getString("status"));

            list.add(r);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}

    public int getPastBookings(int userId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM reservations WHERE user_id=? AND checkout_date < CURDATE()";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    public int getUpcomingBookings(int userId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM reservations WHERE user_id=? AND checkin_date > CURDATE()";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    public double getTotalSpent(int userId) {
        double total = 0;
        String sql = "SELECT SUM(total_bill) FROM reservations WHERE user_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) total = rs.getDouble(1);
        } catch (Exception e) { e.printStackTrace(); }
        return total;
    }

    // Get reservations for user
   public List<Reservation> getUserReservations(int userId) {
    List<Reservation> list = new ArrayList<>();
    String sql = "SELECT * FROM reservations WHERE user_id=? ORDER BY id DESC";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
            Reservation r = new Reservation();

            // Match your Reservation class fields and setters
            r.setReservationId(rs.getInt("id"));
            r.setRoomType(rs.getString("room_type"));
            r.setCheckinDate(rs.getDate("checkin_date"));   // keep as java.sql.Date
            r.setCheckoutDate(rs.getDate("checkout_date")); // keep as java.sql.Date
            r.setStatus(rs.getString("status"));

            list.add(r);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
//getTodayCheckins()
    public int getTodayCheckins() {
    int count = 0;
    String sql = "SELECT COUNT(*) FROM reservations WHERE checkin_date = CURDATE()";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            count = rs.getInt(1);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return count;
}
   //getTodayCheckouts()
    public int getTodayCheckouts() {
    int count = 0;
    String sql = "SELECT COUNT(*) FROM reservations WHERE checkout_date = CURDATE()";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            count = rs.getInt(1);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return count;
}
   //getAvailableRooms
    public int getAvailableRooms() {
    int count = 0;
    String sql = "SELECT COUNT(*) FROM rooms WHERE status='Available'";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            count = rs.getInt(1);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return count;
}
    
   // getOccupiedRooms
    public int getOccupiedRooms() {
    int count = 0;
    String sql = "SELECT COUNT(*) FROM rooms WHERE status='Occupied'";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {
            count = rs.getInt(1);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return count;
}
    
         // Get all reservations
    public List<Reservation> getAllReservations() {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations ORDER BY reservation_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while(rs.next()) {
                Reservation r = new Reservation();
                r.setReservationId(rs.getInt("reservation_id"));
                r.setGuestName(rs.getString("guest_name"));
                r.setRoomType(rs.getString("room_type"));
                r.setCheckinDate(rs.getDate("checkin_date"));
                r.setCheckoutDate(rs.getDate("checkout_date"));
                r.setStatus(rs.getString("status"));
                list.add(r);
            }

        } catch(Exception e) { e.printStackTrace(); }

        return list;
    }

    // Add new reservation
    public boolean addReservation(Reservation r) {
        String sql = "INSERT INTO reservations (guest_name, room_type, checkin_date, checkout_date, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, r.getGuestName());
            ps.setString(2, r.getRoomType());
            ps.setDate(3, r.getCheckinDate());
            ps.setDate(4, r.getCheckoutDate());
            ps.setString(5, r.getStatus());

            return ps.executeUpdate() > 0;

        } catch(Exception e) { e.printStackTrace(); }
        return false;
    }

    // Update reservation
    public boolean updateReservation(Reservation r) {
        String sql = "UPDATE reservations SET guest_name=?, room_type=?, checkin_date=?, checkout_date=?, status=? WHERE reservation_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, r.getGuestName());
            ps.setString(2, r.getRoomType());
            ps.setDate(3, r.getCheckinDate());
            ps.setDate(4, r.getCheckoutDate());
            ps.setString(5, r.getStatus());
            ps.setInt(6, r.getReservationId());

            return ps.executeUpdate() > 0;

        } catch(Exception e) { e.printStackTrace(); }
        return false;
    }

    // Delete reservation
    public boolean deleteReservation(int reservationId) {
        String sql = "DELETE FROM reservations WHERE reservation_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reservationId);
            return ps.executeUpdate() > 0;

        } catch(Exception e) { e.printStackTrace(); }
        return false;
    }

    // Get reservation by ID
    public Reservation getReservationById(int id) {
        Reservation r = null;
        String sql = "SELECT * FROM reservations WHERE reservation_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                r = new Reservation();
                r.setReservationId(rs.getInt("reservation_id"));
                r.setGuestName(rs.getString("guest_name"));
                r.setRoomType(rs.getString("room_type"));
                r.setCheckinDate(rs.getDate("checkin_date"));
                r.setCheckoutDate(rs.getDate("checkout_date"));
                r.setStatus(rs.getString("status"));
            }

        } catch(Exception e) { e.printStackTrace(); }

        return r;
    }

    // Cancel reservation
    public boolean cancelReservation(int reservationId, int userId) {
        String sql = "UPDATE reservations SET status='cancelled' WHERE id=? AND user_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reservationId);
            ps.setInt(2, userId);
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch(Exception e) { e.printStackTrace(); return false; }
    }

        // 1. Total reservations
    public int getTotalReservations() {
        String sql = "SELECT COUNT(*) AS total FROM reservations";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if(rs.next()){
                return rs.getInt("total");
            }
        } catch(Exception e) { e.printStackTrace(); }
        return 0;
    }

    // 2. Total revenue
    public double getTotalRevenue() {
        String sql = "SELECT SUM(total_bill) AS revenue FROM reservations";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if(rs.next()){
                return rs.getDouble("revenue");
            }
        } catch(Exception e) { e.printStackTrace(); }
        return 0;
    }

    // 3. Latest reservations as HTML rows
    public String getLatestReservationsHTML() {
        StringBuilder sb = new StringBuilder();
        String sql = "SELECT * FROM reservations ORDER BY checkin_date DESC LIMIT 5";
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()) {
            while(rs.next()){
                sb.append("<tr>");
                sb.append("<td>").append(rs.getString("guest_name")).append("</td>");
                sb.append("<td>").append(rs.getString("room_type")).append("</td>");
                sb.append("<td>").append(rs.getDate("checkin_date")).append("</td>");
                sb.append("<td>").append(rs.getDate("checkout_date")).append("</td>");
                sb.append("<td>").append(rs.getString("status")).append("</td>");
                sb.append("</tr>");
            }
        } catch(Exception e) { e.printStackTrace(); }
        return sb.toString();
        
    }

    
    }

