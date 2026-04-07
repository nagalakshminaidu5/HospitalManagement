<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.dao.DoctorDAO,com.model.DoctorModel" %>

<%
    int doctorId = Integer.parseInt(request.getParameter("doctor_id"));
    int departmentId = Integer.parseInt(request.getParameter("department_id"));

    DoctorDAO dao = new DoctorDAO();
    DoctorModel d = dao.getDoctorById(doctorId);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Doctor</title>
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
            flex-shrink: 0;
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
        .card-header i {
            margin-right: 5px;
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
        <div class="container mt-4">
            <div class="card shadow-lg border-0">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0"><i class="bi bi-pencil-square"></i> Edit Doctor Details</h4>
                </div>
                <div class="card-body">
                    <form action="UpdateDoctorController" method="post">

                        <input type="hidden" name="doctor_id" value="<%= d.getDoctor_id() %>">
                        <input type="hidden" name="department_id" value="<%= departmentId %>">

                        <div class="row g-3">

                            <div class="col-md-6">
                                <label class="form-label">Username</label>
                                <input type="text" class="form-control form-control-sm" name="username"
                                       value="<%= d.getUsername() %>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Password</label>
                                <input type="password" class="form-control form-control-sm" name="password"
                                       value="<%= d.getPassword() %>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">First Name</label>
                                <input type="text" class="form-control form-control-sm" name="first_name"
                                       value="<%= d.getFirst_name() %>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Last Name</label>
                                <input type="text" class="form-control form-control-sm" name="last_name"
                                       value="<%= d.getLast_name() %>" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Specialty</label>
                                <input type="text" class="form-control form-control-sm" name="specialty"
                                       value="<%= d.getSpecialty() %>">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Qualification</label>
                                <input type="text" class="form-control form-control-sm" name="qualification"
                                       value="<%= d.getQualification() %>">
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">Experience (Years)</label>
                                <input type="number" class="form-control form-control-sm" name="experience"
                                       value="<%= d.getExperience() %>">
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">Gender</label>
                                <select class="form-select form-select-sm" name="gender">
                                    <option <%= d.getGender().equals("Male") ? "selected" : "" %>>Male</option>
                                    <option <%= d.getGender().equals("Female") ? "selected" : "" %>>Female</option>
                                    <option <%= d.getGender().equals("Other") ? "selected" : "" %>>Other</option>
                                </select>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">Contact Number</label>
                                <input type="text" class="form-control form-control-sm" name="contact_number"
                                       value="<%= d.getContact_number() %>">
                            </div>

                            <div class="col-md-12">
                                <label class="form-label">Email</label>
                                <input type="email" class="form-control form-control-sm" name="email"
                                       value="<%= d.getEmail() %>">
                            </div>

                        </div>

                        <div class="mt-4 text-end">
                            <a href="ViewDoctorController?u=<%= departmentId %>" class="btn btn-secondary me-2">
                                Cancel
                            </a>
                            <button type="submit" class="btn btn-success px-4">
                                Update Doctor
                            </button>
                        </div>

                    </form>
                </div>
            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
