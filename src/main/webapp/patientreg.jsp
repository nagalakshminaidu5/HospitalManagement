<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Registration</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)),
                url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3') 
                no-repeat center center fixed;
    background-size: cover;
    min-height: 100vh;
}

/* Left branding section (no separate background now) */
.left-panel {
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 40px;
}

/* Glass registration card */
.glass-card {
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(12px);
    border-radius: 20px;
    padding: 40px;
    color: white;
    box-shadow: 0 10px 40px rgba(0,0,0,0.5);
}

/* Inputs */
.form-control, .form-select {
    background: rgba(255,255,255,0.9);
}

/* Button */
.btn-custom {
    background: linear-gradient(to right, #00c6ff, #0072ff);
    border: none;
}

.btn-custom:hover {
    background: linear-gradient(to right, #0072ff, #00c6ff);
}

</style>

</head>
<body>

<div class="container-fluid">
    <div class="row min-vh-100">

        <!-- Left Branding Section -->
        <div class="col-md-6 left-panel d-none d-md-flex">
            <div>
                <h1><i class="bi bi-hospital"></i> CityCare Hospital</h1>
                <p class="mt-3">
                    Providing world-class healthcare services with trusted professionals.
                </p>
            </div>
        </div>

        <!-- Right Registration Form -->
        <div class="col-md-6 d-flex align-items-center justify-content-center">
            <div class="glass-card w-100" style="max-width:500px;">

                <h3 class="text-center mb-4">Patient Registration</h3>

                <!-- Dynamic Messages -->
                <%
                    String success = request.getParameter("success");
                    String error = request.getParameter("error");
                    if(success != null){
                %>
                    <div class="alert alert-success">Registration Successful!</div>
                <%
                    }
                    if(error != null){
                %>
                    <div class="alert alert-danger">Registration Failed! Try again.</div>
                <%
                    }
                %>

                <form method="post" action="RegisterController">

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

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <input type="text" class="form-control" name="first_name" placeholder="First Name" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <input type="text" class="form-control" name="last_name" placeholder="Last Name" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <input type="email" class="form-control" name="email" placeholder="Email Address" required>
                    </div>

                    <div class="mb-3">
                        <input type="tel" class="form-control" name="contact_number" placeholder="Contact Number" required>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <input type="number" class="form-control" name="age" placeholder="Age" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <select class="form-select" name="gender" required>
                                <option value="">Gender</option>
                                <option>Male</option>
                                <option>Female</option>
                                <option>Other</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-3">
                        <textarea class="form-control" name="address" rows="2" placeholder="Address" required></textarea>
                    </div>

                    <div class="mb-3">
                        <textarea class="form-control" name="medical_history" rows="2"
                            placeholder="Medical History (Optional)"></textarea>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-custom btn-lg text-white">
                            Register
                        </button>
                    </div>

                    <div class="text-center mt-3">
                        <a href="patientlogin.jsp" class="text-white">
                            Already have an account? Login
                        </a>
                    </div>

                </form>

            </div>
        </div>

    </div>
</div>

<script>
function togglePassword() {
    var pass = document.getElementById("password");
    pass.type = pass.type === "password" ? "text" : "password";
}
</script>

</body>
</html>
