<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.AppointmentModel" %>
<%@ page session="true" %>

<%
    // Session check
    if (session.getAttribute("doctor") == null) {
        response.sendRedirect("doctorlogin.jsp");
        return;
    }

    AppointmentModel a =
        (AppointmentModel) request.getAttribute("appointment");

    if (a == null) {
%>
        <div class="alert alert-danger text-center">
            Appointment details not found.
        </div>
<%
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Complete Appointment</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">
</head>

<body>

<div class="container mt-5">

<div class="card shadow">
<div class="card-body">

<h4 class="mb-4 text-primary">Complete Appointment</h4>

<div class="row mb-3">
    <div class="col-md-6">
        <p><b>Patient:</b> <%= a.getPatient_name() %></p>
        <p><b>Purpose:</b> <%= a.getPurpose() %></p>
    </div>
    <div class="col-md-6">
        <p><b>Date:</b> <%= a.getAppointment_date() %></p>
        <p><b>Time:</b> <%= a.getAppointment_time() %></p>
    </div>
</div>

<hr>

<form method="post" action="DoctorAppointmentDetailsController">

    <input type="hidden" name="appointment_id"
           value="<%= a.getAppointment_id() %>">

    <div class="mb-3">
        <label class="form-label fw-bold">
            Problem Description
        </label>
        <textarea name="problem_description"
                  class="form-control"
                  rows="4"
                  placeholder="Enter patient problem..."
                  required></textarea>
    </div>

    <div class="mb-3">
        <label class="form-label fw-bold">
            Prescribed Tablets
        </label>
        <input type="text"
               name="prescribed_tablets"
               class="form-control"
               placeholder="Example: Paracetamol 500mg - 2 times a day"
               required>
    </div>

    <div class="d-flex justify-content-between mt-4">
        <a href="DoctorAppointmentController"
           class="btn btn-outline-secondary">
            ← Back
        </a>

        <button type="submit"
                class="btn btn-success">
            Finish Appointment
        </button>
    </div>

</form>

</div>
</div>

</div>

</body>
</html>
