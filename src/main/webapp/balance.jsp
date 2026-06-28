<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, com.atm.connection.DBConnection" %>

<%
    if(session.getAttribute("acc_no") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int accNo = (int) session.getAttribute("acc_no");
    double balance = 0;

    String accStr = String.valueOf(accNo);
    String maskedAccNo = "**" + accStr.substring(accStr.length() - 2);

    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps =
            con.prepareStatement("SELECT balance FROM users WHERE acc_no=?");
        ps.setInt(1, accNo);

        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            balance = rs.getDouble("balance");
        }
        con.close();
    } catch(Exception e){
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Check Balance</title>

<style>
body{
   <%--margin:0;
    font-family:"Segoe UI", Arial;
    background:linear-gradient(to right,#141e30,#243b55);
    font-size:18px;--%>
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

.box{
    width:430px;
    margin:120px auto;
    background:white;
    padding:45px 35px;
    border-radius:16px;
    text-align:center;
    box-shadow:0 12px 28px rgba(0,0,0,0.35);
}

/* green success circle */
.success-circle{
    width:95px;
    height:95px;
    margin:0 auto 22px;
    background:#2ecc71;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
}

.success-circle span{
    color:white;
    font-size:48px;
    font-weight:bold;
}

/* SUCCESS heading */
h2{
    font-size:30px;
    margin-bottom:10px;
    color:#141e30;
}

/* 🔥 THIS TEXT SIZE INCREASED */
.success-text{
    font-size:21px;     /* was small, now clear */
    color:#444;
    margin-bottom:22px;
    font-weight:500;
}

/* account number */
.acc{
    font-size:22px;
    margin:14px 0;
    font-weight:bold;
}

/* balance amount */
.balance{
    font-size:40px;
    font-weight:bold;
    color:#141e30;
    margin:22px 0;
}

button{
    width:100%;
    padding:15px;
    margin-top:22px;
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
</style>
</head>

<body>

<div class="box">

    <div class="success-circle">
        <span>✓</span>
    </div>

    <h2>Success</h2>

    <div class="success-text">
        Bank account balance fetched successfully
    </div>

    <div class="acc">
        Account No: <%= maskedAccNo %>
    </div>

    <div class="balance">
        ₹ <%= String.format("%.2f", balance) %>
    </div>

    <button onclick="location.href='dashboard.jsp'">
        Back to Dashboard
    </button>

</div>

</body>
</html>