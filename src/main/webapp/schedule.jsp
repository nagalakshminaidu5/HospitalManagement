<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.time.*, java.time.format.TextStyle" %>
<%@ page import="com.dao.DoctorScheduleDAO, com.dao.AppointmentDAO, com.dao.DoctorDAO" %>
<%@ page import="com.model.Doctor_ScheduleModel, com.model.PatientsModel" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Select Time Slot</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    .slot-btn {
        min-width: 110px;
        margin: 6px;
        border-radius: 20px;
        font-weight: 500;
    }
    .slot-available {
        background-color: #e6fff2;
        color: #0f5132;
        border: 1px solid #badbcc;
    }
    .slot-available:hover {
        background-color: #198754;
        color: #fff;
    }
    .slot-booked {
        background-color: #f8d7da;
        color: #842029;
        cursor: not-allowed;
    }
</style>
</head>
<body>

<%
    // Check patient session
    PatientsModel patient = (PatientsModel) session.getAttribute("patient");
    if (patient == null) {
        response.sendRedirect("patientlogin.jsp");
        return;
    }

    // Get doctorId safely (from request parameter or attribute)
    String doctorIdParam = request.getParameter("doctor_id");
    if (doctorIdParam == null) doctorIdParam = String.valueOf(request.getAttribute("doctor_id"));
    if (doctorIdParam == null) {
        out.println("<div class='alert alert-danger'>Doctor not selected. Go back to doctors page.</div>");
        return;
    }
    int doctorId = Integer.parseInt(doctorIdParam);

    // Get appointment date safely
    String appointmentDate = request.getParameter("appointment_date");
    if (appointmentDate == null) appointmentDate = (String) request.getAttribute("appointment_date");
    if (appointmentDate == null || appointmentDate.isEmpty()) appointmentDate = LocalDate.now().toString();

    LocalDate date = LocalDate.parse(appointmentDate);
    String dayOfWeek = date.getDayOfWeek().getDisplayName(TextStyle.FULL, Locale.ENGLISH).toUpperCase();

    DoctorScheduleDAO scheduleDAO = new DoctorScheduleDAO();
    AppointmentDAO appointmentDAO = new AppointmentDAO();
    List<Doctor_ScheduleModel> schedules = scheduleDAO.getScheduleByDoctorAndDay(doctorId, dayOfWeek);

    // Messages from controller
    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
%>

<div class="container mt-5">
<div class="card shadow-sm">
<div class="card-body">

<h4 class="mb-2">Select Appointment Time</h4>
<p class="text-muted">
    <b>Date:</b> <%= appointmentDate %> |
    <b>Day:</b> <%= dayOfWeek %>
</p>

<!-- Show messages -->
<% if (errorMessage != null) { %>
    <div class="alert alert-danger"><%= errorMessage %></div>
<% } %>
<% if (successMessage != null) { %>
    <div class="alert alert-success"><%= successMessage %></div>
<% } %>

<!-- Date picker -->
<form method="get" action="schedule.jsp" class="row g-2 mb-4">
    <input type="hidden" name="doctor_id" value="<%= doctorId %>">
    <div class="col-auto">
        <input type="date" name="appointment_date"
               value="<%= appointmentDate %>"
               min="<%= LocalDate.now() %>" class="form-control" required>
    </div>
    <div class="col-auto">
        <button class="btn btn-primary">Change Date</button>
    </div>
</form>

<%
    if (schedules.isEmpty()) {
%>
    <div class="alert alert-warning">
        Doctor is not available on <b><%= dayOfWeek %></b>
    </div>
<%
    } else {
%>

<div class="d-flex flex-wrap">

<%
    for (Doctor_ScheduleModel ds : schedules) {
        LocalTime start = LocalTime.parse(ds.getStart_time());
        LocalTime end = LocalTime.parse(ds.getEnd_time());

        while (start.plusMinutes(30).compareTo(end) <= 0) {
            String slot = start.toString();
            boolean available = appointmentDAO.isSlotAvailable(doctorId, appointmentDate, slot);
%>

    <% if (available) { %>
        <button type="button"
                class="btn slot-btn slot-available"
                onclick="openConfirmModal('<%= slot %>')">
            <%= slot %>
        </button>
    <% } else { %>
        <button class="btn slot-btn slot-booked" disabled title="Already booked">
            <%= slot %>
        </button>
    <% } %>

<%
            start = start.plusMinutes(30);
        }
    }
%>

</div>
<% } %>
<!-- Hidden booking form -->
<form id="bookingForm" action="BookAppointmentController" method="post" class="mt-3">
    <input type="hidden" name="doctor_id" value="<%= doctorId %>">
    <input type="hidden" name="appointment_date" value="<%= appointmentDate %>">
    <input type="hidden" name="appointment_time" id="slotInput">

    <!-- Purpose selection -->
    <div class="mb-3">
        <label for="purposeSelect" class="form-label">Select Purpose:</label>
        <select name="purpose" id="purposeSelect" class="form-select" required>
            <option value="" disabled selected>Choose purpose</option>
            <option value="Consultation">Consultation</option>
            <option value="Follow-up">Follow-up</option>
            <option value="Lab Test">Lab Test</option>
            <option value="Prescription Refill">Prescription Refill</option>
            <option value="Other">Other</option>
        </select>
    </div>
</form>

<!-- Back button -->
<%
    int departmentId = new DoctorDAO().getDepartmentIdByDoctor(doctorId);
%>
<div class="mt-4">
    <a href="doctors.jsp?u=<%= departmentId %>" class="btn btn-outline-secondary">← Back</a>
</div>

</div>
</div>
</div>

<!-- Confirmation Modal -->
<div class="modal fade" id="confirmModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">Confirm Appointment</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">
        <p>You are booking an appointment on:</p>
        <h6 class="text-primary">
            <span id="confirmDate"><%= appointmentDate %></span> at <span id="confirmTime"></span>
        </h6>
        <p class="text-muted mt-2">Do you want to continue?</p>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-success" onclick="submitBooking()">Confirm Booking</button>
      </div>

    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    function openConfirmModal(slot) {
        document.getElementById("slotInput").value = slot;
        document.getElementById("confirmTime").innerText = slot;
        let modal = new bootstrap.Modal(document.getElementById("confirmModal"));
        modal.show();
    }

    function submitBooking() {
        document.getElementById("bookingForm").submit();
    }
</script>

</body>
</html>
