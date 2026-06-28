<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.Date" %>

<%
    if(session.getAttribute("acc_no") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int accNo = (int) session.getAttribute("acc_no");
    double amount = (double) session.getAttribute("last_amount");
    String type = (String) session.getAttribute("last_type");
    String accType = (String) session.getAttribute("last_acc_type");

    // 🔐 Mask account number (only last 2 digits)
    String accStr = String.valueOf(accNo);
    String maskedAcc = "**" + accStr.substring(accStr.length() - 2);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ATM Receipt</title>

<style>
body{
   <%-- margin:0;
    font-family:Courier New, monospace;
    background:#f2f2f2;--%>
     margin:0;
    font-family:"Segoe UI", Arial;
    font-size:18px;

    /* 🔹 Background image */
    background: url("images/mini1.jpeg");
    background-size:cover;
    background-repeat:no-repeat;
    background-position:center;
    height:100vh;
}

.receipt{
    width:320px;
    margin:60px auto;
    background:white;
    padding:20px;
    border:2px dashed #000;
}

h3{
    text-align:center;
    margin-bottom:10px;
}

p{
    margin:6px 0;
    font-size:14px;
}

hr{
    border:1px dashed #000;
}

button{
    width:100%;
    padding:10px;
    margin-top:10px;
    background:#141e30;
    color:white;
    border:none;
    cursor:pointer;
}

@media print{
    button{
        display:none;
    }
}
</style>

</head>

<body>

<div class="receipt">
    <h3>ATM RECEIPT</h3>
    <hr>

    <p><b>Account No :</b> <%= maskedAcc %></p>
    <p><b>Account Type :</b> <%= accType %></p>
    <p><b>Transaction :</b> <%= type %></p>
    <p><b>Amount :</b> ₹ <%= amount %></p>
    <p><b>Date & Time :</b> <%= new Date() %></p>

    <hr>
    <p style="text-align:center;">Thank You 😊</p>

    <button onclick="window.print()">Print Receipt</button>
    <button onclick="location.href='dashboard.jsp'">Back to Dashboard</button>
</div>

</body>
</html>