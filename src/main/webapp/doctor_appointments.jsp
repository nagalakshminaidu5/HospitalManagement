<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, com.model.AppointmentModel" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Appointments</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-4">

<h3 class="mb-3">My Appointments</h3>
<a href="index.jsp" class="btn btn-success mb-3">
        logout
</a>

<%
@SuppressWarnings("unchecked")
List<AppointmentModel> appointments =
        (List<AppointmentModel>) request.getAttribute("appointments");

if (appointments == null) {
    appointments = new ArrayList<>();
}
%>
<table class="table table-bordered table-striped">
<thead class="table-dark">

<tr>
    <th>Date</th>
    <th>Time</th>
    <th>Patient</th>
    <th>Purpose</th>
    <th>Status</th>
    <th>Action</th>
</tr>
</thead>

<tbody>
<%
if (appointments.isEmpty()) {
%>
<tr>
    <td colspan="6" class="text-center text-muted">
        No appointments found
    </td>
</tr>
<%
} else {
    for (AppointmentModel a : appointments) {
%>
<tr>
    <td><%= a.getAppointment_date() %></td>
    <td><%= a.getAppointment_time() %></td>
    <td><%= a.getPatient_name() %></td>
    
    <td><%= a.getPurpose() %></td>
    <td>
        <span class="badge 
            <%= "Booked".equals(a.getStatus()) ? "bg-warning" : "bg-success" %>">
            <%= a.getStatus() %>
        </span>
    </td>
    <td>
		<a href="DoctorAppointmentDetailsController?appointment_id=<%= a.getAppointment_id() %>"
		   class="btn btn-primary btn-sm">
		   View / Complete
		</a>
		<% if ("Completed".equals(a.getStatus())) { %>
		    <a href="DoctorPrescriptionController?appointment_id=<%= a.getAppointment_id() %>"
		       class="btn btn-success btn-sm">
		       View Prescription
		    </a>
		<% } else { %>
		    <span class="text-muted">Pending</span>
		<% } %>
    </td>
</tr>
<%
    }
}
%>
</tbody>
</table>

</div>

</body>
</html>
