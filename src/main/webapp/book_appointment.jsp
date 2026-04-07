<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Appointment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>
<div class="container mt-4">

<h2>Confirm Appointment</h2>

<form action="BookAppointmentController" method="post">
    <input type="hidden" name="doctor_id" value="<%=request.getParameter("doctor_id")%>">
    <input type="hidden" name="appointment_date" value="<%=request.getParameter("appointment_date")%>">
    <input type="hidden" name="appointment_time" value="<%=request.getParameter("appointment_time")%>">

    <div class="mb-3">
        <label class="form-label">Purpose</label>
        <input type="text" name="purpose" class="form-control" required>
    </div>

    <button type="submit" class="btn btn-success">Confirm Booking</button>
    <a href="view_departments.jsp" class="btn btn-secondary">Cancel</a>
</form>

</div>
</body>
</html>
