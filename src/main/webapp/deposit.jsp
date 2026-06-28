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
<title>Deposit</title>

<style>
body{
    margin:0;
    font-family:"Segoe UI", Arial;
    font-size:18px;

    /* 🔹 Clear background image */
    background: url("images/deposit2.jpg") center/cover no-repeat fixed;
}

/* semi-transparent box only, no full-page overlay */
.box{
    position:relative;
    z-index:1;
    width:420px;
    margin:90px auto;
    background: rgba(255,255,255,0.9);  /* semi-transparent white for readability */
    backdrop-filter: blur(3px);         /* subtle blur */
    padding:35px;
    border-radius:14px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.35);
}

h2{
    font-size:28px;
    margin-bottom:20px;
    color:#141e30;
}

p{
    font-size:19px;
    margin-bottom:10px;
}

.type-box{
    display:flex;
    justify-content:space-between;
    margin:20px 0;
}

.type-box label{
    flex:1;
    margin:6px;
    padding:14px;
    border:2px solid #141e30;
    border-radius:10px;
    cursor:pointer;
    font-weight:bold;
    font-size:18px;
    transition:0.3s;
}

input[type=radio]{
    display:none;
}

input[type=radio]:checked + label{
    background:#141e30;
    color:white;
    transform:scale(1.05);
}

input[type=number]{
    width:95%;
    padding:14px;
    margin:20px 0;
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

/* 🔹 Back to dashboard button */
.back-btn{
    display:block;
    width:100%;
    margin-top:12px;
    padding:14px;
    border:2px solid #141e30;
    border-radius:8px;
    text-decoration:none;
    font-size:19px;
    font-weight:bold;
    color:#141e30;
    transition:0.3s;
    text-align:center;
}

.back-btn:hover{
    background:#141e30;
    color:white;
}

.error{
    color:red;
    font-size:17px;
    margin-top:10px;
    font-weight:bold;
}
</style>
</head>

<body>

<div class="box">
    <h2>Deposit Amount</h2>

    <form action="deposit" method="post">

        <p><b>Select Account Type</b></p>

        <div class="type-box">
            <input type="radio" name="acc_type" id="saving" value="Saving">
            <label for="saving">Saving</label>

            <input type="radio" name="acc_type" id="current" value="Current">
            <label for="current">Current</label>

            <input type="radio" name="acc_type" id="fixed" value="Fixed">
            <label for="fixed">Fixed</label>
        </div>

        <input type="number" name="amount" placeholder="Enter Amount" required>

        <button type="submit">Deposit</button>

        <!-- 🔹 Back to Dashboard -->
        <a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>
    </form>

    <%
        if(request.getParameter("error") != null){
    %>
        <p class="error">⚠ Please select account type and valid amount</p>
    <%
        }
    %>

</div>

</body>
</html>