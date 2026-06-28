<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if(session.getAttribute("acc_no") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ATM Dashboard</title>

<style>
body{
    margin:0;
    font-family:"Segoe UI", Arial;
    
    /* 🔹 Background image */
    background-image: url("images/atm.jpg"); /* images folder me dashboard.jpg */
    background-size: cover;         /* poora screen cover */
    background-position: center;    /* center me align */
    background-repeat: no-repeat;
    background-attachment: fixed;
    
    font-size:18px;
}

.container{
    width:420px;
    margin:90px auto;
    background: rgba(255,255,255,0.92); /* thoda transparent white */
    padding:35px;
    border-radius:14px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.35);
}

h2{
    font-size:30px;
    margin-bottom:25px;
    color:#141e30;
}

a{
    display:block;
    margin:14px 0;
    padding:14px;
    background:#141e30;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-size:19px;
    font-weight:bold;
    transition:0.3s;
}

a:hover{
    background:#243b55;
    transform:scale(1.02);
}

button{
    width:100%;
    padding:14px;
    background:#b30000;
    color:white;
    border:none;
    border-radius:8px;
    font-size:18px;
    cursor:pointer;
    margin-top:20px;
    font-weight:bold;
}

button:hover{
    background:#800000;
}
</style>
</head>

<body>

<div class="container">
    <h2>ATM Dashboard</h2>

    <a href="balance.jsp">Check Balance</a>
    <a href="deposit.jsp">Deposit</a>
    <a href="withdraw.jsp">Withdraw</a>
    <a href="miniStatement.jsp">Mini Statement</a>

    <form action="logout" method="post">
        <button type="submit">Logout</button>
    </form>
</div>

</body>
</html>