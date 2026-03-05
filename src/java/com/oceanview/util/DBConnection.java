
package com.oceanview.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection connection;

    private DBConnection(){}

    public static Connection getConnection(){

        try{

            if(connection == null || connection.isClosed()){

                Class.forName("com.mysql.cj.jdbc.Driver");

                String url = "jdbc:mysql://localhost:3306/oceanview_resort?useSSL=false&serverTimezone=UTC";
                String username = "root";
                String password = "";

                connection = DriverManager.getConnection(url, username, password);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return connection;
    }
}



















/*package com.oceanview.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection connection;

    public static Connection getConnection() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    private DBConnection() {}

    public static Connection getInstance() {

        try {
            if (connection == null || connection.isClosed()) {

                // Load MySQL driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Change DB name / password if needed
                String url = "jdbc:mysql://localhost:3306/oceanview_resort?useSSL=false&serverTimezone=UTC";
                String username = "root";
                String password = ""; // your MySQL password

                connection = DriverManager.getConnection(url, username, password);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return connection;
    }
}*/


