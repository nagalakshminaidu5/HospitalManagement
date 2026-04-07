<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.AdminModel" %>
<%@ page session="true" %>
<%
    AdminModel admin = (AdminModel) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Staff</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f6f9; }
        .sidebar { height: 100vh; background-color: #343a40; color: white; padding-top: 20px; }
        .sidebar a { color: white; text-decoration: none; display: block; padding: 10px 20px; margin-bottom: 5px; border-radius: 5px; }
        .sidebar a:hover { background-color: #495057; }
        .content { padding: 30px; width: 100%; }
    </style>
</head>
<body>
<div class="d-flex">

    <!-- Sidebar -->
    <div class="sidebar flex-shrink-0 p-3">
        <h4 class="text-center mb-4"><i class="bi bi-shield-lock"></i> Admin Panel</h4>
        <a href="adminDashboard.jsp"><i class="bi bi-house"></i> Dashboard</a>
        <a href="manageDepartments.jsp"><i class="bi bi-building"></i> Departments</a>
        <a href="manageDoctors.jsp"><i class="bi bi-person-badge"></i> Doctors</a>
        <a href="manageStaff.jsp"><i class="bi bi-people-fill"></i> Staff</a>
        <a href="managePatients.jsp"><i class="bi bi-people"></i> Patients</a>
        <a href="manageAppointments.jsp"><i class="bi bi-calendar-check"></i> Appointments</a>
        <a href="doctorSchedules.jsp"><i class="bi bi-calendar-range"></i> Doctor Schedules</a>
        <a href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content flex-grow-1">
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white text-center">
                            <h4 class="mb-0"><i class="bi bi-person-plus-fill"></i> Add New Staff</h4>
                        </div>
                        <div class="card-body">
                            <form action="AddStaffController" method="post">
                                <div class="mb-3">
                                    <label for="username" class="form-label">Username</label>
                                    <input type="text" class="form-control" name="username" id="username" required>
                                </div>
                                <div class="mb-3">
                                    <label for="password" class="form-label">Password</label>
                                    <input type="password" class="form-control" name="password" id="password" required>
                                </div>
                                <div class="mb-3">
                                    <label for="name" class="form-label">Name</label>
                                    <input type="text" class="form-control" name="name" id="name" required>
                                </div>
                                <div class="mb-3">
                                    <label for="contact_number" class="form-label">Contact Number</label>
                                    <input type="text" class="form-control" name="contact_number" id="contact_number" required>
                                </div>
                                <div class="d-flex justify-content-between">
                                    <button type="submit" class="btn btn-success"><i class="bi bi-check-circle"></i> Add Staff</button>
                                    <a href="managestaff.jsp" class="btn btn-secondary"><i class="bi bi-x-circle"></i> Cancel</a>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
