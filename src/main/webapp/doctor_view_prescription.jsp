<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.AppointmentDetailModel" %>
<%@ page session="true" %>

<%
AppointmentDetailModel p = (AppointmentDetailModel) request.getAttribute("prescription");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Prescription Details</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background-color: #f8f9fa;
    }
    .card {
        border-radius: 12px;
    }
    .card-header {
        background-color: #0d6efd;
        color: white;
        font-weight: bold;
        font-size: 1.2rem;
        border-top-left-radius: 12px;
        border-top-right-radius: 12px;
    }
    .badge-status {
        font-size: 1rem;
        padding: 0.5em 0.8em;
    }
</style>
</head>
<body>

<div class="container mt-5">

    <% if(p == null) { %>
        <div class="alert alert-danger text-center">
            Prescription details not found.
        </div>
    <% } else { %>

    <div class="card shadow-sm">
        <div class="card-header">
            Prescription Details
        </div>
        <div class="card-body">
            <div class="row mb-3">
                <div class="col-md-6"><b>Patient Name:</b> <span class="text-primary"><%= p.getPatient_name() %></span></div>
                <div class="col-md-3"><b>Date:</b> <%= p.getAppointment_date() %></div>
                <div class="col-md-3"><b>Time:</b> <%= p.getAppointment_time() %></div>
            </div>

            <hr>

            <div class="mb-3">
                <h5>Problem Description</h5>
                <p class="border p-3 rounded bg-light">
                    <%= p.getProblem_description() != null ? p.getProblem_description() : "Not provided" %>
                </p>
            </div>

            <div class="mb-3">
                <h5>Prescribed Tablets</h5>
                <p class="border p-3 rounded bg-light">
                    <%= p.getPrescribed_tablets() != null ? p.getPrescribed_tablets() : "Not provided" %>
                </p>
            </div>

            <a href="DoctorAppointmentController" class="btn btn-secondary">
                <i class="bi bi-arrow-left"></i> Back to Appointments
            </a>
        </div>
    </div>

    <% } %>

</div>

<!-- Bootstrap JS and icons -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
