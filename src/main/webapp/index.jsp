<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome | ATM</title>

<style>
body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:"Segoe UI", Arial;
    color:white;

    /* Background image with overlay gradient */
    background: 
        linear-gradient(rgba(20,30,48,0.75), rgba(36,59,85,0.75)),
        url("images/atm.jpg");
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
}

.box{
    text-align:center;
}

/* 🔥 WELCOME TEXT */
.welcome{
    font-size:40px;          
    letter-spacing:3px;
    margin-bottom:12px;
    color:#00ffcc;
    font-weight:bold;
}

/* ATM NAME + BANK LOGO */
h1{
    font-size:56px;          
    margin:12px 0;
}

/* typing text */
h2{
    font-size:32px;          
    font-weight:normal;
    height:40px;
}

/* Progress bar */
.progress{
    width:380px;
    height:16px;
    background:#444;
    border-radius:10px;
    overflow:hidden;
    margin:35px auto;
}

.bar{
    height:100%;
    width:0;
    background:#00ffcc;
    animation: load 4.5s linear forwards;
}

@keyframes load{
    0%{width:0;}
    100%{width:100%;}
}

.footer{
    margin-top:22px;
    font-size:20px;          
    opacity:0.85;
}
</style>

<script>
let text = "Secure • Fast • Reliable Banking";
let i = 0;

function typing(){
    if(i < text.length){
        document.getElementById("type").innerHTML += text.charAt(i);
        i++;
        setTimeout(typing, 70);
    }
}

// auto redirect after 5 seconds
setTimeout(function(){
    window.location.href = "login.jsp";
}, 4800);

window.onload = typing;
</script>

</head>

<body>

<div class="box">
    <div class="welcome">WELCOME</div>

    <h1>🏦 ATM Management System</h1>

    <h2 id="type"></h2>

    <div class="progress">
        <div class="bar"></div>
    </div>

    <div class="footer">Initializing system, please wait…</div>
</div>

</body>
</html>