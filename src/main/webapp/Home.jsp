<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MediCare | Hospital Management System</title>
    <link rel="stylesheet" href="style1.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

    <header>
        <nav>
            <div class="logo">Medi<span>Care</span></div>
            <div class="auth-buttons">
            	<a href="index.jsp" class="btn-primary">Home Portal</a>
                <a href="adminlogin.jsp" >Admin Login</a>
                <a href="pharmacy_login.jsp" >Staff Login</a>
                <a href="doctorlogin.jsp" >Doctor Login</a>
                <a href="patientlogin.jsp" >Patient Register</a>
                
            </div>
        </nav>
    </header>

    <section class="hero">
        <div class="hero-container">
            <div class="hero-text">
                <span class="badge">Health Management System</span>
                <h1>Digital Healthcare <br> Made Simple.</h1>
                <p>Book appointments, view medical records, and consult with top specialists—all from one secure platform.</p>
                
                <div class="hero-actions">
                    <a href="patient/patientRegister.jsp" class="btn-main">Get Started</a>
                    <a href="patient/bookAppointment.jsp" class="btn-link"><i class="fas fa-calendar-check"></i> Book Now</a>
                </div>
            </div>
            <div class="hero-visual">
                <img src="https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&q=80&w=800" alt="Medical Technology">
            </div>
        </div>
    </section>

    <section class="portal-grid">
        <div class="portal-card">
            <i class="fas fa-user-injured"></i>
            <h3>For Patients</h3>
            <p>Access your health dashboard, book visits, and chat with doctors.</p>
            <a href="patient/patientLogin.jsp">Go to Patient Area &rarr;</a>
        </div>
        <div class="portal-card">
            <i class="fas fa-user-md"></i>
            <h3>For Doctors</h3>
            <p>Manage your schedule, update patient records, and view appointments.</p>
            <a href="patient/patientLogin.jsp">Doctor Login &rarr;</a>
        </div>
        <div class="portal-card">
            <i class="fas fa-user-shield"></i>
            <h3>For Admin</h3>
            <p>Manage staff, generate reports, and control hospital resources.</p>
            <a href="admin/adminLogin.jsp">Admin Dashboard &rarr;</a>
        </div>
        <div class="portal-card">
            <i class="fas fa-user-shield"></i>
            <h3>For Admin</h3>
            <p>Manage staff, generate reports, and control hospital resources.</p>
            <a href="admin/adminLogin.jsp">Admin Dashboard &rarr;</a>
        </div>
        
    </section>
    

    <script src="js/validation.js"></script>
</body>
</html>