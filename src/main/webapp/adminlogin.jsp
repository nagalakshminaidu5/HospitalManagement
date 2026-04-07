<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
    body{
        margin:0;
        padding:0;
        font-family: Arial, Helvetica, sans-serif;
        height:100vh;
        display:flex;
        justify-content:center;
        align-items:center;
        background: linear-gradient(135deg, #1d2671, #c33764);
    }

    .container{
        width:350px;
        background:white;
        padding:40px;
        border-radius:12px;
        box-shadow:0 15px 35px rgba(0,0,0,0.4);
        text-align:center;
    }

    h2{
        margin-bottom:30px;
        color:#333;
    }

    input{
        width:100%;
        padding:12px;
        margin-bottom:20px;
        border-radius:6px;
        border:1px solid #ccc;
        font-size:14px;
        transition:0.3s;
    }

    input:focus{
        border-color:#c33764;
        outline:none;
        box-shadow:0 0 8px #c33764;
    }

    button{
        width:100%;
        padding:12px;
        border:none;
        border-radius:6px;
        background:#1d2671;
        color:white;
        font-size:16px;
        cursor:pointer;
        transition:0.3s;
    }

    button:hover{
        background:#c33764;
    }
</style>

</head>

<body>
    <div class="container">
        <h2>Admin Login</h2>
        <form method="post" action="AdminController">
            <input type="text" name="username" id="username" placeholder="Admin Username">
            <input type="password" name="password" id="password" placeholder="Password">
            <button type="submit">Login</button>
        </form>
    </div>
</body>
</html>
