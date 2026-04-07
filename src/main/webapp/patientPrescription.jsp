<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.dao.PrescriptionDAO,com.model.PrescriptionModel" %>

<%
    Integer patientId = (Integer) session.getAttribute("patient_id");

    if (patientId == null) {
        response.sendRedirect("patientlogin.jsp");
        return;
    }

    PrescriptionDAO dao = new PrescriptionDAO();
    List<PrescriptionModel> list = dao.getPatientPrescriptions(patientId);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Your Prescriptions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-4">

<h2>Your Prescriptions</h2>

<% if (list.isEmpty()) { %>
    <div class="alert alert-warning">No prescriptions available.</div>
<% } else { %>
<table class="table table-bordered">
    <tr>
        <th>Doctor</th>
        <th>Problem</th>
        <th>Prescribed Tablets</th>
        <th>Date</th>
    </tr>
<% for (PrescriptionModel p : list) { %>
<tr>
    <td><%= p.getDoctorName() %></td>
    <td><%= p.getProblemDescription() %></td>
    <td><%= p.getPrescribedTablets() %></td>
    <td><%= p.getUpdatedAt() %></td>
</tr>
<% } %>
</table>
<% } %>

<a href="view_departments.jsp" class="btn btn-secondary">Back to Departments</a>

</div>
</body>
</html>
