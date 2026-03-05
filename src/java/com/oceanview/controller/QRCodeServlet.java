/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.oceanview.controller;

import com.oceanview.model.User;
import com.google.zxing.*;
import com.google.zxing.qrcode.QRCodeWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.client.j2se.MatrixToImageWriter;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

import java.io.OutputStream;

@WebServlet("/QRCodeServlet")
public class QRCodeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, java.io.IOException {

        User user = (User) request.getSession().getAttribute("user");

        String data = "Name: " + user.getUsername()
                + "\nUser ID: " + user.getId()
                + "\nEmail: " + user.getUsername();

        response.setContentType("image/png");

        try {
            QRCodeWriter qrCodeWriter = new QRCodeWriter();
            BitMatrix matrix = qrCodeWriter.encode(data, BarcodeFormat.QR_CODE, 200, 200);

            OutputStream out = response.getOutputStream();
            MatrixToImageWriter.writeToStream(matrix, "PNG", out);
            out.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}