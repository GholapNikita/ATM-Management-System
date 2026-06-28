<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Account Created</title>
<style>
body {
    margin:0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(to right,#141e30,#243b55);
    font-size:18px;
}

.box {
    width: 400px;
    margin: 120px auto;
    padding: 35px;
    background: white;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 10px 25px rgba(0,0,0,0.35);
}

h2 {
    font-size: 28px;
    color: #141e30;
    margin-bottom: 15px;
}

h3 {
    font-size: 24px;
    color: #141e30;
    margin: 15px 0;
}

p {
    font-size: 18px;
    color: #141e30;
    margin: 10px 0;
}

a {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 25px;
    background: #141e30;
    color: white;
    text-decoration: none;
    font-size: 18px;
    border-radius: 8px;
    font-weight: bold;
}

a:hover {
    background: #243b55;
}
</style>
</head>
<body>

<div class="box">
    <h2>✅ Account Created Successfully</h2>
    <p>Your Account Number is:</p>
    <h3><%= request.getParameter("acc_no") %></h3>

    <a href="login.jsp">Go to Login</a>
</div>

</body>
</html>