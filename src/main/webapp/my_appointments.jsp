<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.model.AppointmentModel, com.dao.AppointmentDAO, com.model.PatientsModel" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Appointments</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<%
    // Check if patient is logged in
    PatientsModel patient = (PatientsModel) session.getAttribute("patient");
    if (patient == null) {
        response.sendRedirect("patientlogin.jsp");
        return;
    }

    AppointmentDAO dao = new AppointmentDAO();
    List<AppointmentModel> appointments = dao.getAppointmentsByPatient(patient.getPatient_id());

    String message = (String) request.getAttribute("message");
%>

<div class="container mt-4">
    <h2>My Appointments</h2>

    <!-- Success message -->
    <% if (message != null) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <%= message %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <!-- Appointments Table -->
    <table class="table table-hover table-striped mt-3">
        <thead class="table-dark">
            <tr>
                <th>S.No</th>
                <th>Doctor ID</th>
                <th>Date</th>
                <th>Time</th>
                <th>Purpose</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <%
            if (appointments != null && !appointments.isEmpty()) {
                int count = 1;
                for (AppointmentModel a : appointments) {
        %>
            <tr>
                <td><%= count++ %></td>
                <td><%= a.getDoctor_id() %></td>
                <td><%= a.getAppointment_date() %></td>
                <td><%= a.getAppointment_time() %></td>
                <td><%= a.getPurpose() %></td>
                <td>
                    <% if ("Booked".equalsIgnoreCase(a.getStatus())) { %>
                        <span class="badge bg-success">Booked</span>
                    <% } else { %>
                        <span class="badge bg-secondary"><%= a.getStatus() %></span>
                    <% } %>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="6" class="text-center">No appointments found.</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

    <!-- Action Buttons -->
    <div class="mt-3">
        <a href="view_departments.jsp" class="btn btn-primary me-2">Book Another Appointment</a>
        <a href="LogoutServlet" class="btn btn-danger">Logout</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
