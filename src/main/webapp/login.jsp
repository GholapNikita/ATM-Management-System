<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ATM Login</title>

<style>
/* 🔥 BACKGROUND IMAGE FIX */
body{
    margin:0;
    font-family:"Segoe UI", Arial;
    font-size:18px;

    background-image: url("images/pin11.jpg");
    background-size: cover;        /* FULL SCREEN FIT */
    background-position: center;   /* CENTER me rahe */
    background-repeat: no-repeat;  /* repeat band */
    height:100vh;
}

/* LOGIN BOX */
.box{
    width:380px;
    margin:120px auto;
    padding:35px;
    background: rgba(255,255,255,0.95);
    border-radius:14px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.4);
}

h2{
    font-size:28px;
    margin-bottom:20px;
    color:#141e30;
}

input{
    width:95%;
    padding:14px;
    margin:12px 0;
    font-size:18px;
    border-radius:8px;
    border:1px solid #aaa;
}

button{
    width:100%;
    padding:14px;
    background:#141e30;
    color:white;
    border:none;
    font-size:19px;
    cursor:pointer;
    border-radius:8px;
    font-weight:bold;
}

button:hover{
    background:#243b55;
}

.error{
    color:red;
    font-size:17px;
    margin-top:12px;
    font-weight:bold;
}

.link{
    margin-top:18px;
    font-size:17px;
}

.link a{
    text-decoration:none;
    font-weight:bold;
    color:#141e30;
}
</style>
</head>

<body>

<div class="box">
    <h2>🔐 ATM Login</h2>

    <form action="login" method="post">
        <input type="text" name="acc_no" placeholder="Account Number" required>
        <input type="password" name="pin" placeholder="PIN" required>
        <button type="submit">Login</button>
    </form>

    <%
        if(request.getParameter("error") != null){
    %>
        <p class="error">❌ Invalid Account Number or PIN</p>
    <%
        }
    %>

    <div class="link">
        New user / Forgot PIN?  
        <a href="register.jsp">Set PIN</a>
    </div>
</div>

</body>
</html>