<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if(session.getAttribute("acc_no")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Withdraw Amount</title>

<style>
body{
    margin:0;
    font-family:"Segoe UI", Arial, sans-serif;
    font-size:18px;

    /* 🔹 Background image clear */
    background: url("images/withdraw1.jpeg") center/cover no-repeat fixed;
}

/* 🔹 Remove overlay for exact image color */

/* Box styling */
.box{
    position:relative;
    z-index:1;
    width:400px;
    margin:120px auto;
    background: rgba(255,255,255,0.95);  /* semi-transparent white */
    backdrop-filter: blur(5px);          /* real glass effect */
    padding:35px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.35);
}

h2{
    font-size:30px;
    color:#141e30;
    margin-bottom:25px;
}

/* Account type options */
.option{
    border:2px solid #141e30;
    padding:15px;
    margin:12px 0;
    cursor:pointer;
    border-radius:8px;
    font-weight:bold;
    font-size:19px;
    transition: all 0.3s;
}

.option:hover{
    background:#141e30;
    color:white;
}

/* Amount input */
#amountDiv{
    margin-top:25px;
}

input[type=number]{
    width:90%;
    padding:14px;
    margin:15px 0;
    font-size:18px;
    border-radius:6px;
    border:1px solid #ccc;
}

/* Withdraw button */
button{
    width:95%;
    padding:14px;
    background:#141e30;
    color:white;
    border:none;
    cursor:pointer;
    font-size:18px;
    border-radius:6px;
    margin-top:12px;
}

button:hover{
    background:#243b55;
}

/* Back to dashboard button */
.back-btn{
    display:block;
    width:95%;
    padding:14px;
    margin-top:12px;
    border:2px solid #141e30;
    border-radius:6px;
    text-decoration:none;
    font-size:18px;
    font-weight:bold;
    color:#141e30;
    transition: all 0.3s;
    text-align:center;
}

.back-btn:hover{
    background:#141e30;
    color:white;
}
</style>

<script>
function setType(type){
    document.getElementById("acc_type").value = type;
    document.getElementById("amountDiv").style.display = "block";
}
</script>

</head>
<body>

<div class="box">
<h2>Withdraw</h2>

<form action="withdraw" method="post">

    <input type="hidden" name="acc_type" id="acc_type">

    <div class="option" onclick="setType('Saving')">Saving Account</div>
    <div class="option" onclick="setType('Current')">Current Account</div>
    <div class="option" onclick="setType('Fixed')">Fixed Deposit</div>

    <div id="amountDiv" style="display:none;">
        <input type="number" name="amount" placeholder="Enter amount" required>
        <button type="submit">Withdraw</button>

        <!-- Back to Dashboard -->
        <a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>
    </div>

</form>

</div>
</body>
</html>