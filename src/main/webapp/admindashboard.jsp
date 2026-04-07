<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.AdminModel" %>
<%@ page session="true" %>
<%
    AdminModel admin = (AdminModel) session.getAttribute("admin");
    if(admin == null){
        response.sendRedirect("adminlogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f4f6f9;
    min-height: 100vh;
}

.sidebar {
    height: 100vh;
    background-color: #343a40;
    color: white;
    padding-top: 20px;
}

.sidebar a {
    color: white;
    text-decoration: none;
    display: block;
    padding: 10px 20px;
    margin-bottom: 5px;
    border-radius: 5px;
}

.sidebar a:hover {
    background-color: #495057;
}

.content {
    padding: 30px;
}

.navbar-custom {
    background-color: #007bff;
}

.navbar-custom .navbar-brand {
    color: white;
}
.card i {
    font-size: 40px;
    color: #007bff;
}
</style>
</head>
<body>

<div class="d-flex">

    <!-- Sidebar -->
    <div class="sidebar flex-shrink-0 p-3">
        <h4 class="text-center mb-4"><i class="bi bi-shield-lock"></i> Admin Panel</h4>
        <a href="admindashboard.jsp"><i class="bi bi-house"></i> Dashboard</a>
        <a href="departments.jsp"><i class="bi bi-building"></i> Departments</a>
        <a href="managedoctors.jsp"><i class="bi bi-person-badge"></i> Doctors</a>
        <a href="managestaff.jsp"><i class="bi bi-people-fill"></i> Staff</a>
        <a href="managePatients.jsp"><i class="bi bi-people"></i> Patients</a>
        <a href="manageAppointments.jsp"><i class="bi bi-calendar-check"></i> Appointments</a>
        <a href="doctorSchedules.jsp"><i class="bi bi-calendar-range"></i> Doctor Schedules</a>
        <a href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content flex-grow-1">

        <nav class="navbar navbar-expand-lg navbar-custom mb-4">
            <div class="container-fluid">
                <span class="navbar-brand">Welcome, <%= admin.getUsername() %>!</span>
            </div>
        </nav>

        <div class="container">
            <div class="row g-3">

                <div class="col-md-4">
                    <div class="card shadow-sm text-center p-3">
                        <i class="bi bi-building"></i>
                        <h5 class="mt-2">Departments</h5>
                        <p class="card-text">Manage hospital departments and services.</p>
                        <a href="departments.jsp" class="btn btn-primary btn-sm">Go</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card shadow-sm text-center p-3">
                        <i class="bi bi-person-badge"></i>
                        <h5 class="mt-2">Doctors</h5>
                        <p class="card-text">Manage hospital doctors and their schedules.</p>
                        <a href="manageDoctors.jsp" class="btn btn-primary btn-sm">Go</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card shadow-sm text-center p-3">
                        <i class="bi bi-people-fill"></i>
                        <h5 class="mt-2">Staff</h5>
                        <p class="card-text">Manage hospital staff and their roles.</p>
                        <a href="manageStaff.jsp" class="btn btn-primary btn-sm">Go</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card shadow-sm text-center p-3">
                        <i class="bi bi-people"></i>
                        <h5 class="mt-2">Patients</h5>
                        <p class="card-text">View and manage patient information.</p>
                        <a href="managePatients.jsp" class="btn btn-primary btn-sm">Go</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card shadow-sm text-center p-3">
                        <i class="bi bi-calendar-check"></i>
                        <h5 class="mt-2">Appointments</h5>
                        <p class="card-text">Manage doctor appointments and schedules.</p>
                        <a href="manageAppointments.jsp" class="btn btn-primary btn-sm">Go</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card shadow-sm text-center p-3">
                        <i class="bi bi-calendar-range"></i>
                        <h5 class="mt-2">Doctor Schedules</h5>
                        <p class="card-text">View and manage doctor schedules.</p>
                        <a href="doctorSchedules.jsp" class="btn btn-primary btn-sm">Go</a>
                    </div>
                </div>

            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
