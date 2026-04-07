<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.PharmacyDAO, com.model.PharmacyStaff, com.model.AdminModel" %>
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
<title>Manage Staff</title>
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
    width: 100%;
}
.table thead {
    background-color: #007bff;
    color: white;
}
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
        <a href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content flex-grow-1">
        <div class="container">
            <h2>Staff Members</h2>

            <!-- Add Staff Button -->
            <a href="add_staff.jsp" class="btn btn-success mb-3"><i class="bi bi-person-plus"></i> Add New Staff</a>

            <table class="table table-hover table-striped">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Username</th>
                        <th>Name</th>
                        <th>Contact Number</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    PharmacyDAO dao = new PharmacyDAO();
                    List<PharmacyStaff> staffList = dao.getAllStaff();
                    for(PharmacyStaff s : staffList){
                %>
                    <tr>
                        <td><%= s.getStaff_id() %></td>
                        <td><%= s.getUsername() %></td>
                        <td><%= s.getName() %></td>
                        <td><%= s.getContact_number() %></td>
                        <td>
                            <a href="edit_staff.jsp?staff_id=<%= s.getStaff_id() %>" class="btn btn-sm btn-warning me-1">
                                <i class="bi bi-pencil-square"></i> Edit
                            </a>
                            <a href="DeleteStaffController?staff_id=<%= s.getStaff_id() %>"
							   class="btn btn-danger btn-sm"
							   onclick="return confirm('Are you sure you want to delete this staff?');">
							   <i class="bi bi-trash"></i>Delete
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
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
