/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */


package com.oceanview.dao;

import com.oceanview.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;



public class RoomDAO {

    // Admin Dashboard: total rooms
    public static int getTotalRooms() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM rooms"; // make sure rooms table exists
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if(rs.next()) count = rs.getInt(1);
        } catch(Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    // Optional: get available rooms dropdown
    public static String getAvailableRoomsDropdown() {
        StringBuilder sb = new StringBuilder();
        sb.append("<option value='Single'>Double Deluxe</option>");
        sb.append("<option value='Double'>Single Deluxe</option>");
        sb.append("<option value='Suite'>Honeymoon Suit</option>");
        sb.append("<option value='Suite'>Economy Double</option>");
        return sb.toString();
    }
}




/* package com.oceanview.dao;

//import com.oceanview.util.DBConnection;
//import java.sql.*;

public class RoomDAO {

    // Other methods you already have

    // Add this method exactly
    public static String getAvailableRoomsDropdown() {
        StringBuilder sb = new StringBuilder();
        try {
            Connection con = DBConnection.getInstance();
            PreparedStatement ps = con.prepareStatement(
                "SELECT room_id, room_number FROM rooms WHERE status='Available'");
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                sb.append("<option value='")
                  .append(rs.getInt("room_id"))
                  .append("'>Room ")
                  .append(rs.getString("room_number"))
                  .append("</option>");
            }
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
        return sb.toString();
    }
}
*/

