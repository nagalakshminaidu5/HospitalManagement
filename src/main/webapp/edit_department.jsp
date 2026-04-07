<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.dao.DepartmentDAO, com.model.DepartmentModel, com.model.AdminModel" %>
<%@ page session="true" %>
<%
    AdminModel admin = (AdminModel) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("u"));
    DepartmentDAO dao = new DepartmentDAO();
    DepartmentModel department = dao.getById(id);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Department</title>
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
.card-header {
    font-weight: bold;
    letter-spacing: 0.5px;
}
.btn i {
    margin-right: 5px;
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
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-lg-6 col-md-8">
                    <div class="card shadow-sm">
                        <div class="card-header bg-info text-white text-center">
                            <i class="bi bi-pencil-square"></i> Edit Department
                        </div>
                        <div class="card-body">
                            <form action="UpdateDepartmentController" method="post">

                                <input type="hidden" name="department_id" value="<%= department.getDepartment_id() %>">

                                <!-- Department ID -->
                                <div class="mb-3">
                                    <label class="form-label">Department ID</label>
                                    <input type="text" class="form-control" value="<%= department.getDepartment_id() %>" readonly>
                                </div>

                                <!-- Department Name -->
                                <div class="mb-3">
                                    <label class="form-label">Department Name</label>
                                    <input type="text" class="form-control" name="department_name" value="<%= department.getDepartment_name() %>" required>
                                </div>

                                <!-- Location -->
                                <div class="mb-3">
                                    <label class="form-label">Location</label>
                                    <input type="text" class="form-control" name="location" value="<%= department.getLocation() %>" required>
                                </div>

                                <!-- Buttons -->
                                <div class="d-flex justify-content-between">
                                    <a href="departments.jsp" class="btn btn-secondary">
                                        <i class="bi bi-x-circle"></i> Cancel
                                    </a>
                                    <button type="submit" class="btn btn-success">
                                        <i class="bi bi-check-circle"></i> Update Department
                                    </button>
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
