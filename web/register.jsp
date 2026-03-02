<%-- 
    Document   : register
    Created on : Feb 28, 2026, 2:05:56 PM
    Author     : LKProfessionals
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register | Ocean View Resort</title>
    <meta charset="UTF-8">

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
            width:400px;
            padding:40px;
            border-radius:20px;
            background:rgba(255,255,255,0.15);
            backdrop-filter:blur(15px);
            border:1px solid rgba(255,255,255,0.3);
            box-shadow:0 8px 32px rgba(0,0,0,0.3);
            color:white;
        }

        .glass-box h2{
            text-align:center;
            margin-bottom:25px;
        }

        .input-group{
            margin-bottom:18px;
        }

        .input-group input{
            width:100%;
            padding:12px;
            border:none;
            border-radius:10px;
            outline:none;
            background:rgba(255,255,255,0.2);
            color:white;
        }

        .input-group input::placeholder{
            color:#eee;
        }

        .btn{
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

        .link{
            margin-top:20px;
            text-align:center;
        }

        .link a{
            color:white;
            text-decoration:none;
        }

        .link a:hover{
            text-decoration:underline;
        }

    </style>
</head>

<body>

<div class="glass-box">
    <h2>Register</h2>

    <form action="register" method="post">

        <div class="input-group">
            <input type="text" name="username" placeholder="Full Name" required>
        </div>

        <div class="input-group">
            <input type="email" name="email" placeholder="Email" required>
        </div>

        <div class="input-group">
            <input type="password" name="password" placeholder="Password" required>
        </div>
        
         
        <button type="submit" class="btn">Create Account</button>

        <div class="link">
            Already have an account?
            <a href="login.jsp">Login</a>
        </div>

    </form>
</div>

</body>
</html>