<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pharmacy Staff Login</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3')
                no-repeat center center fixed;
    background-size: cover;
    min-height: 100vh;
}

.left-section {
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
}

.login-box {
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(15px);
    border-radius: 20px;
    padding: 40px;
    width: 100%;
    max-width: 400px;
    color: white;
    box-shadow: 0 10px 40px rgba(0,0,0,0.4);
}

.form-control {
    background: rgba(255,255,255,0.9);
}

.form-control:focus {
    box-shadow: none;
    border-color: #28a745;
}

.btn-login {
    background: linear-gradient(to right, #28a745, #20c997);
    border: none;
    color: white;
}

.btn-login:hover {
    background: linear-gradient(to right, #20c997, #28a745);
}
</style>

</head>
<body>

<div class="container-fluid">
    <div class="row min-vh-100">

        <!-- Left Branding -->
        <div class="col-md-6 left-section d-none d-md-flex">
            <div>
                <h1><i class="bi bi-capsule-pill"></i> Pharmacy Department</h1>
                <p class="mt-3">
                    Secure Medicine Management & Inventory System
                </p>
            </div>
        </div>

        <!-- Right Login Form -->
        <div class="col-md-6 d-flex align-items-center justify-content-center">
            <div class="login-box">

                <h3 class="text-center mb-4">Pharmacy Staff Login</h3>

                <form method="post" action="PharmacyLoginController">

                    <div class="mb-3 input-group">
                        <span class="input-group-text">
                            <i class="bi bi-person"></i>
                        </span>
                        <input type="text" name="username" 
                               class="form-control" placeholder="Username" required>
                    </div>

                    <div class="mb-3 input-group">
                        <span class="input-group-text">
                            <i class="bi bi-lock"></i>
                        </span>
                        <input type="password" name="password" 
                               class="form-control" placeholder="Password" required>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-login btn-lg">
                            Login
                        </button>
                    </div>

                    <%
					    String error = request.getParameter("error");
					    if(error != null){
					%>
					    <p class="text-danger mt-3 text-center">
					        Invalid username or password
					    </p>
					<%
					    }
					%>
                    

                </form>

            </div>
        </div>

    </div>
</div>

</body>
</html>
