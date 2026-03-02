<%-- 
    Document   : help
    Created on : Mar 1, 2026, 12:13:23 PM
    Author     : LKProfessionals
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Help | Ocean View Resort</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        body{
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
            background:url("${pageContext.request.contextPath}/image/banner_bg.jpg") no-repeat center center/cover;
            position:relative;
        }

        body::before{
            content:"";
            position:absolute;
            width:100%;
            height:100%;
            background:rgba(0,0,0,0.45);
        }

        .glass-box{
            position:relative;
            width:420px;
            padding:40px;
            border-radius:20px;
            background:rgba(255,255,255,0.15);
            backdrop-filter:blur(15px);
            border:1px solid rgba(255,255,255,0.3);
            box-shadow:0 8px 32px rgba(0,0,0,0.3);
            color:white;
        }

        ul{
            margin-top:15px;
            padding-left:20px;
        }

        li{
            margin-bottom:10px;
        }

        .btn{
            margin-top:20px;
            width:100%;
            padding:12px;
            border:none;
            border-radius:10px;
            background:white;
            color:black;
            font-weight:600;
            cursor:pointer;
            transition:0.3s;
        }

        .btn:hover{
            background:transparent;
            border:1px solid white;
            color:white;
        }

    </style>
</head>

<body>

<div class="glass-box">
    <h2>Help Section</h2>

    <ul>
        <li>Admin manages all reservations.</li>
        <li>Receptionist creates and confirms bookings.</li>
        <li>User can search and view reservation details.</li>
    </ul>

    <button onclick="window.location.href='login.jsp'" class="btn">
        Back to Login
    </button>
</div>

</body>
</html>