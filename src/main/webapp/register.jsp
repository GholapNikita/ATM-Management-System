<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>New User Registration</title>
<style>
body {
    margin:0;
    font-family: "Segoe UI", Arial, sans-serif;
    
    /* 🔥 Background image */
    background-image: url("images/pin11.jpg"); /* tumhara image folder me */
    background-size: cover;        /* image fit poora screen me */
    background-position: center;   /* center me align */
    background-repeat: no-repeat;
    background-attachment: fixed;

    font-size: 18px; /* Overall font bigger */
}

.box {
    width: 400px;
    margin: 100px auto;
    padding: 35px;
    background: rgba(255,255,255,0.92); /* thoda transparent white box */
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 10px 25px rgba(0,0,0,0.35);
}

h2 {
    font-size: 28px;
    color: #141e30;
    margin-bottom: 15px;
}

input {
    width: 95%;
    padding: 12px;
    margin: 12px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 18px;
}

button {
    width: 100%;
    padding: 14px;
    margin-top: 15px;
    background: #141e30;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 18px;
    cursor: pointer;
    font-weight: bold;
}

button:hover {
    background: #243b55;
}

p, a {
    font-size: 17px;
    margin-top: 12px;
    font-weight: bold;
    color: #141e30;
}

a {
    text-decoration: none;
}

.error-msg {
    color: red;
    margin-top: 10px;
}

.success-msg {
    color: green;
    margin-top: 10px;
}
</style>
</head>
<body>

<div class="box">
    <h2>Set PIN / Create Account</h2>
    
    <form action="register" method="post">
        <input type="text" name="name" placeholder="Full Name" required><br>
        <input type="text" name="acc_no" placeholder="Account Number" required><br>
        <input type="password" name="pin" placeholder="PIN" required><br>
        <button type="submit">Create Account</button>
    </form>

    <%-- Dynamic messages --%>
    <%
        if(request.getParameter("error") != null){
            out.println("<p class='error-msg'>Error! Account not created or Account No already exists.</p>");
        }
        if("registered".equals(request.getParameter("msg"))){
            out.println("<p class='success-msg'>✅ Account created successfully! Login now.</p>");
        }
    %>

    <p><a href="login.jsp">Back to Login</a></p>
</div>

</body>
</html>