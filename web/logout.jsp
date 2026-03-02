<%-- 
    Document   : logout
    Created on : Mar 2, 2026, 8:11:16 PM
    Author     : LKProfessionals
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    session.invalidate();   // Destroy session
    response.sendRedirect("login.jsp");  // Redirect to login page
%>
