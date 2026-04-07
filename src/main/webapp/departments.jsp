<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.dao.DepartmentDAO,com.model.DepartmentModel" %>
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
<title>Admin Dashboard - Departments</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f4f6f9;
    min-height: 100vh;
}

.sidebar {
    width: 220px;
    background-color: #343a40;
    color: white;
    min-height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    padding-top: 20px;
}

.sidebar a {
    color: white;
    text-decoration: none;
    display: block;
    padding: 12px 20px;
    margin-bottom: 5px;
    border-radius: 5px;
    transition: 0.3s;
}

.sidebar a:hover {
    background-color: #495057;
}

.main-content {
    margin-left: 240px;
    padding: 30px;
}

.navbar-custom {
    background-color: #007bff;
    color: white;
    padding: 10px 20px;
    border-radius: 8px;
    margin-bottom: 20px;
}

.card i {
    font-size: 40px;
    color: #007bff;
}

.table th, .table td {
    vertical-align: middle;
}

.btn-sm {
    min-width: 70px;
}
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <h4 class="text-center mb-4"><i class="bi bi-shield-lock"></i> Admin Panel</h4>
    <a href="admindashboard.jsp"><i class="bi bi-house"></i> Dashboard</a>
    <a href="manageDepartments.jsp"><i class="bi bi-building"></i> Departments</a>
    <a href="manageDoctors.jsp"><i class="bi bi-person-badge"></i> Doctors</a>
    <a href="manageStaff.jsp"><i class="bi bi-people-fill"></i> Staff</a>
    <a href="managePatients.jsp"><i class="bi bi-people"></i> Patients</a>
    <a href="manageAppointments.jsp"><i class="bi bi-calendar-check"></i> Appointments</a>
    <a href="doctorSchedules.jsp"><i class="bi bi-calendar-range"></i> Doctor Schedules</a>
    <a href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
</div>

<!-- Main Content -->
<div class="main-content">
    <div class="navbar-custom">
        <span>Welcome, <%= admin.getUsername() %>!</span>
    </div>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Departments</h2>
        <div>
            <a href="add_department.jsp" class="btn btn-success me-2"><i class="bi bi-plus-circle"></i> Add Department</a>
            <a href="admindashboard.jsp" class="btn btn-secondary"><i class="bi bi-arrow-left-circle"></i> Back</a>
        </div>
    </div>

    <div class="table-responsive">
    <table class="table table-hover table-striped align-middle">
        <thead class="table-dark">
            <tr>
                <th>Department ID</th>
                <th>Department Name</th>
                <th>Location</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            DepartmentDAO dm = new DepartmentDAO();
            List<DepartmentModel> list = dm.getAllDepartments();
            for (DepartmentModel d : list) {
        %>
            <tr>
                <td><%= d.getDepartment_id() %></td>
                <td><%= d.getDepartment_name() %></td>
                <td><%= d.getLocation() %></td>
                <td>
                    <a href="edit_department.jsp?u=<%= d.getDepartment_id() %>" class="btn btn-sm btn-warning me-1">
                        <i class="bi bi-pencil-square"></i> Edit
                    </a>
                    <a href="DeleteDepartmentController?id=<%= d.getDepartment_id() %>" class="btn btn-sm btn-danger me-1" onclick="return confirm('Are you sure you want to delete this department?');">
                        <i class="bi bi-trash"></i> Delete
                    </a>
                    <a href="ViewDoctorController?u=<%= d.getDepartment_id() %>" class="btn btn-sm btn-primary">
                        <i class="bi bi-eye"></i> Doctors
                    </a>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
