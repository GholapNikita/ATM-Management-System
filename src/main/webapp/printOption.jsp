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
<title>Print Option</title>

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
    width:420px;
    margin:150px auto;
    background:white;
    padding:35px;
    border-radius:14px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.35);
}

h2{
    font-size:28px;
    color:#141e30;
    margin-bottom:10px;
}

p{
    font-size:20px;
    margin:20px 0;
}

.btn-box{
    display:flex;
    justify-content:space-around;
    margin-top:25px;
}

button{
    width:140px;
    padding:14px;
    background:#141e30;
    color:white;
    border:none;
    cursor:pointer;
    font-size:18px;
    border-radius:8px;
    font-weight:bold;
}

button:hover{
    background:#243b55;
}

.no-btn{
    background:#777;
}

.no-btn:hover{
    background:#555;
}
</style>
</head>

<body>

<div class="box">
    <h2>✅ Transaction Successful</h2>
    <p>Do you want to print receipt?</p>

    <div class="btn-box">
        <form action="printReceipt.jsp" method="post">
            <button type="submit">YES</button>
        </form>

        <form action="dashboard.jsp" method="get">
            <button type="submit" class="no-btn">NO</button>
        </form>
    </div>
</div>

</body>
</html>