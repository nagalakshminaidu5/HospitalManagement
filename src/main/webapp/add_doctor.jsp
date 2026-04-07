<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.DepartmentDAO, com.model.DepartmentModel, com.model.AdminModel" %>
<%@ page session="true" %>
<%
    AdminModel admin = (AdminModel) session.getAttribute("admin");
    if(admin == null){
        response.sendRedirect("adminlogin.jsp");
        return;
    }

    DepartmentDAO deptDao = new DepartmentDAO();
    List<DepartmentModel> deptList = deptDao.getAllDepartments();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Doctor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f6f9;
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
        .card-header {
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
        <a href="doctorSchedules.jsp"><i class="bi bi-calendar-range"></i> Doctor Schedules</a>
        <a href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>

    <!-- Content -->
    <div class="content flex-grow-1">
        <div class="container">
            <div class="card shadow-sm">
                <div class="card-header text-center">
                    <h4><i class="bi bi-person-plus-fill"></i> Add New Doctor</h4>
                </div>
                <div class="card-body">
                    <form action="AddDoctorController" method="post">
                        <div class="row g-3">

                            <div class="col-md-6">
                                <label class="form-label">Username</label>
                                <input type="text" class="form-control form-control-sm" name="username" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Password</label>
                                <input type="password" class="form-control form-control-sm" name="password" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">First Name</label>
                                <input type="text" class="form-control form-control-sm" name="first_name" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Last Name</label>
                                <input type="text" class="form-control form-control-sm" name="last_name" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Specialty</label>
                                <input type="text" class="form-control form-control-sm" name="specialty" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Qualification</label>
                                <input type="text" class="form-control form-control-sm" name="qualification" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Experience (years)</label>
                                <input type="number" class="form-control form-control-sm" name="experience" min="0" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Gender</label>
                                <select class="form-select form-select-sm" name="gender" required>
                                    <option value="">Select Gender</option>
                                    <option value="Male">Male</option>
                                    <option value="Female">Female</option>
                                    <option value="Other">Other</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Contact Number</label>
                                <input type="text" class="form-control form-control-sm" name="contact_number" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input type="email" class="form-control form-control-sm" name="email" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Department</label>
                                <select class="form-select form-select-sm" name="department_id" required>
                                    <option value="">Select Department</option>
                                    <% for(DepartmentModel dept : deptList) { %>
                                        <option value="<%= dept.getDepartment_id() %>"><%= dept.getDepartment_name() %></option>
                                    <% } %>
                                </select>
                            </div>

                        </div>

                        <div class="mt-4 text-end">
                            <a href="admindashboard.jsp" class="btn btn-secondary btn-sm me-2"><i class="bi bi-x-circle"></i> Cancel</a>
                            <button type="submit" class="btn btn-success btn-sm"><i class="bi bi-check-circle"></i> Add Doctor</button>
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
