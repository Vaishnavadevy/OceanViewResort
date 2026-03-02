/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.oceanview.controller;

import com.oceanview.dao.PaymentDAO;
import com.oceanview.model.User;
import com.oceanview.util.EmailUtil;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if(user == null){
            response.sendRedirect("login.jsp");
            return;
        }

        int reservationId = Integer.parseInt(request.getParameter("reservationId"));
        double amount = Double.parseDouble(request.getParameter("amount"));
        String method = request.getParameter("method");

        PaymentDAO paymentDAO = new PaymentDAO();
        boolean success = paymentDAO.addPayment(reservationId, user.getId(), amount, method);

        if(success){
            // Send email confirmation
            String subject = "Payment Confirmation - Ocean View Resort";
            String msg = "Hello " + user.getUsername() + ",\n\nYour payment of $" + amount + " was successful.\nThank you!";
            EmailUtil.sendEmail(user.getUsername(), subject, msg); // user email stored in username field

            response.sendRedirect("userDashboard.jsp?payment=success");
        } else {
            response.sendRedirect("userDashboard.jsp?payment=fail");
        }
    }
}