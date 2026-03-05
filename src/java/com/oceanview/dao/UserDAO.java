package com.oceanview.dao;

import com.oceanview.model.User;
import com.oceanview.util.DBConnection;
import java.util.List; 
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    // ✅ Register User
    public boolean registerUser(String username, String email, String password, String role) {

    try {
        Connection con = DBConnection.getConnection();

        String sql = "INSERT INTO users(username, email, password, role) VALUES(?,?,?,?)";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, username);
        ps.setString(2, email);
        ps.setString(3, password);
        ps.setString(4, role);   // VERY IMPORTANT

        int rows = ps.executeUpdate();

        con.close();

        return rows > 0;

    } catch (Exception e) {
        e.printStackTrace();
        return false;
    }
}
    
    
   public User authenticate(String email, String password) {

    User user = null;

    try {
        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM users WHERE email=? AND password=?";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, email);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            user = new User();
            user.setId(rs.getInt("id"));
            user.setUsername(rs.getString("username"));
            user.setRole(rs.getString("role"));   // VERY IMPORTANT
        }

        //con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return user;
}


   // New method to get total customers
    public int getTotalCustomers() {
        int count = 0;
        String sql = "SELECT COUNT(*) AS total FROM users WHERE role='user'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                count = rs.getInt("total");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }











}
    
    
    

    // ✅ Authenticate User (Login)
   /* public User authenticate(String username, String password) {

        String sql = "SELECT * FROM users WHERE username=? AND password=?";

        try (Connection conn = DBConnection.getInstance();
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, username);
            pst.setString(2, password);

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));

                return user;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null; // if login fails
    }
}*/