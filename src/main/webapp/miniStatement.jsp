<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, com.atm.connection.DBConnection" %>

<%
    if(session.getAttribute("acc_no") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int accNo = (int) session.getAttribute("acc_no");

    // 🔒 Mask account number
    String accStr = String.valueOf(accNo);
    String maskedAccNo = "**" + accStr.substring(accStr.length() - 2);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mini Statement</title>

<style>
body{
    margin:0;
    font-family:"Segoe UI", Arial;
    font-size:18px;

    /* 🔹 Background image */
    background: url("images/mini1.jpeg") center/cover no-repeat fixed;
}

/* 🔹 light dark overlay for readability */
body::before{
    content:"";
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background: rgba(20,30,48,0.55);
    z-index:0;
}

.box{
    position:relative;
    z-index:1;
    width:500px;
    margin:80px auto;
    background:white;
    padding:35px;
    border-radius:14px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.35);
}

h2{
    font-size:30px;
    margin-bottom:10px;
    color:#141e30;
}

p{
    font-size:20px;
    margin:10px 0;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:25px;
}

th{
    background:#141e30;
    color:white;
    font-size:20px;
    padding:12px;
}

td{
    font-size:19px;
    padding:10px;
}

th, td{
    border:1px solid #141e30;
    text-align:center;
}

button{
    width:100%;
    padding:14px;
    margin-top:20px;
    background:#141e30;
    color:white;
    border:none;
    font-size:19px;
    cursor:pointer;
    border-radius:6px;
}

button:hover{
    background:#243b55;
}

a{
    display:block;
    margin-top:18px;
    text-decoration:none;
    font-size:18px;
    font-weight:bold;
    color:#141e30;
}

/* 🖨 Print only statement */
@media print {
    body * {
        visibility: hidden;
    }
    .box, .box * {
        visibility: visible;
    }
    button, a {
        display:none;
    }
}
</style>
</head>

<body>

<div class="box">
    <h2>🏧 Mini Statement</h2>

    <p><b>Account No:</b> <%= maskedAccNo %></p>

    <table>
        <tr>
            <th>Type</th>
            <th>Amount</th>
            <th>Date & Time</th>
        </tr>

        <%
        boolean hasData = false;
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT type, amount, trans_date FROM transactions WHERE acc_no=? ORDER BY trans_date DESC LIMIT 10"
            );
            ps.setInt(1, accNo);
            ResultSet rs = ps.executeQuery();

            while(rs.next()){
                hasData = true;
        %>
        <tr>
            <td><%= rs.getString("type") %></td>
            <td>₹ <%= rs.getDouble("amount") %></td>
            <td><%= rs.getTimestamp("trans_date") %></td>
        </tr>
        <%
            }
            con.close();
        } catch(Exception e){
        %>
        <tr>
            <td colspan="3">Error loading transactions</td>
        </tr>
        <%
        }
        %>
    </table>

    <%
    if(!hasData){
    %>
        <p style="color:red;font-weight:bold;margin-top:15px;">
            No transactions found
        </p>
    <%
    }
    %>

    <button onclick="window.print()">Print Statement</button>
    <a href="dashboard.jsp">Back to Dashboard</a>
</div>

</body>
</html>