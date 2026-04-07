<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Login</title>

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
    background: linear-gradient(to right, #28a745, #218838);
    border: none;
    color: white;
}

.btn-login:hover {
    background: linear-gradient(to right, #218838, #28a745);
}
</style>
</head>
<body>

<div class="container-fluid">
    <div class="row min-vh-100">

        <!-- Left Branding -->
        <div class="col-md-6 left-section d-none d-md-flex">
            <div>
                <h1><i class="bi bi-person-badge"></i> Doctor Portal</h1>
                <p class="mt-3">
                    Secure login for doctors to manage patients and appointments.
                </p>
            </div>
        </div>

        <!-- Right Login Form -->
        <div class="col-md-6 d-flex align-items-center justify-content-center">
            <div class="login-box">

                <h3 class="text-center mb-4">Doctor Login</h3>

                <!-- Show error message from request attribute -->
                <%
                    String errorMessage = (String) request.getAttribute("errorMessage");
                    if (errorMessage != null) {
                %>
                    <div class="alert alert-danger text-center">
                        <%= errorMessage %>
                    </div>
                <%
                    }
                %>

                <form action="DoctorLoginServlet" method="post">
                    <div class="mb-3 input-group">
                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                        <input type="text" class="form-control" name="username" placeholder="Username" required>
                    </div>

                    <div class="mb-3 input-group">
                        <span class="input-group-text"><i class="bi bi-lock"></i></span>
                        <input type="password" class="form-control" name="password" id="password" placeholder="Password" required>
                        <button type="button" class="btn btn-light" onclick="togglePassword()">
                            <i class="bi bi-eye"></i>
                        </button>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-login btn-lg">
                            Login
                        </button>
                    </div>
                </form>

            </div>
        </div>

    </div>
</div>

<script>
function togglePassword() {
    var password = document.getElementById("password");
    password.type = password.type === "password" ? "text" : "password";
}
</script>

</body>
</html>
