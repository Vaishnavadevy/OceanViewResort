/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.oceanview.controller;

import com.oceanview.model.User;
import com.oceanview.dao.PaymentDAO;
import com.oceanview.dao.ReservationDAO;
import com.oceanview.model.Reservation;
import com.oceanview.util.DBConnection;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

import java.io.OutputStream;

@WebServlet("/InvoiceServlet")
public class InvoiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, java.io.IOException {

        int reservationId = Integer.parseInt(request.getParameter("id"));

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=invoice.pdf");

        try {
            OutputStream out = response.getOutputStream();
            Document document = new Document();
            PdfWriter.getInstance(document, out);

            document.open();

            document.add(new Paragraph("Ocean View Resort Invoice"));
            document.add(new Paragraph("Reservation ID: " + reservationId));
            document.add(new Paragraph("Thank you for choosing us."));
            document.add(new Paragraph("Generated Date: " + java.time.LocalDate.now()));

            document.close();
            out.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
