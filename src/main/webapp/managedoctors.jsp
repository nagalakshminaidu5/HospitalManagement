<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.DoctorDAO, com.model.DoctorModel" %>
<%@ page import="com.model.AdminModel" %>
<%@ page session="true" %>

<%
    AdminModel admin = (AdminModel) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }

    DoctorDAO dao = new DoctorDAO();
    List<DoctorModel> doctors = dao.getAllDoctors(); // assuming this method exists
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Doctors</title>
    <!-- Bootstrap CSS -->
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
    <div class="sidebar">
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
        <div class="container">
            <h2 class="mb-4"><i class="bi bi-person-badge"></i> Manage Doctors</h2>

            <!-- Add New Doctor Button -->
            <a href="add_doctor.jsp" class="btn btn-success mb-3">
                <i class="bi bi-person-plus-fill"></i> Add New Doctor
            </a>

            <table class="table table-hover table-striped">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Username</th>
                        <th>Name</th>
                        <th>Specialty</th>
                        <th>Qualification</th>
                        <th>Experience</th>
                        <th>Gender</th>
                        <th>Contact</th>
                        <th>Email</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for(DoctorModel d : doctors){
                    %>
                    <tr>
                        <td><%= d.getDoctor_id() %></td>
                        <td><%= d.getUsername() %></td>
                        <td><%= d.getFirst_name() %> <%= d.getLast_name() %></td>
                        <td><%= d.getSpecialty() %></td>
                        <td><%= d.getQualification() %></td>
                        <td><%= d.getExperience() %></td>
                        <td><%= d.getGender() %></td>
                        <td><%= d.getContact_number() %></td>
                        <td><%= d.getEmail() %></td>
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
