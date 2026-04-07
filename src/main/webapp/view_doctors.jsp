<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.DoctorDAO, com.model.DoctorModel, com.model.AdminModel" %>
<%@ page session="true" %>
<%
    AdminModel admin = (AdminModel) session.getAttribute("admin");
    if(admin == null){
        response.sendRedirect("adminlogin.jsp");
        return;
    }

    int departmentId = Integer.parseInt(request.getParameter("u"));
    DoctorDAO dao = new DoctorDAO();
    List<DoctorModel> list = dao.getDoctorsByDepartment(departmentId);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctors</title>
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
        .card i {
            font-size: 20px;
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
        <a href="doctorSchedules.jsp"><i class="bi bi-calendar-range"></i> Doctor Schedules</a>
        <a href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content flex-grow-1">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h2><i class="bi bi-person-badge"></i> Doctors List</h2>
                <a href="add_doctor.jsp?department_id=<%=departmentId%>" class="btn btn-success">
                    <i class="bi bi-plus-circle"></i> Add New Doctor
                </a>
            </div>

            <div class="card shadow-sm">
                <div class="card-body">
                    <table class="table table-hover table-striped">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Specialty</th>
                                <th>Qualification</th>
                                <th>Experience</th>
                                <th>Gender</th>
                                <th>Contact</th>
                                <th>Email</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                            for (DoctorModel d : list) {
                        %>
                            <tr>
                                <td><%= d.getDoctor_id() %></td>
                                <td><%= d.getFirst_name() %> <%= d.getLast_name() %></td>
                                <td><%= d.getSpecialty() %></td>
                                <td><%= d.getQualification() %></td>
                                <td><%= d.getExperience() %></td>
                                <td><%= d.getGender() %></td>
                                <td><%= d.getContact_number() %></td>
                                <td><%= d.getEmail() %></td>
                                <td>
                                    <a href="edit_doctor.jsp?doctor_id=<%= d.getDoctor_id() %>&department_id=<%= departmentId %>"
                                       class="btn btn-sm btn-warning me-1">
                                        <i class="bi bi-pencil-square"></i> Edit
                                    </a>
                                    <a href="DeleteDoctorController?id=<%=d.getDoctor_id()%>&u=<%=departmentId%>"
                                       class="btn btn-sm btn-danger"
                                       onclick="return confirm('Are you sure you want to delete this doctor?');">
                                       <i class="bi bi-trash"></i> Delete
                                    </a>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                        </tbody>
                    </table>

                    <a href="departments.jsp" class="btn btn-secondary mt-3">
                        <i class="bi bi-arrow-left-circle"></i> Back to Departments
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
