<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.PharmacyStaff" %>
<%@ page import="com.model.Prescription" %>
<%@ page session="true" %>

<%
    // 1. Session check
    PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");
    if (staff == null) {
        response.sendRedirect("pharmacy_login.jsp");
        return;
    }

    // 2. Prescriptions list
    List<Prescription> prescriptions = (List<Prescription>) request.getAttribute("prescriptions");
    Integer patientId = (Integer) request.getAttribute("patient_id");
    if (patientId == null) {
        response.sendRedirect("view_patients.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Prescriptions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h3>Prescriptions for Patient ID: <%= patientId %></h3>
    <a href="view_patients.jsp" class="btn btn-secondary mb-3">← Back</a>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>Prescription ID</th>
                <th>Medicine Name</th>
                <th>Prescribed Tablets</th>
                <th>Quantity to Give</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            if (prescriptions == null || prescriptions.isEmpty()) {
        %>
            <tr><td colspan="5" class="text-center">No prescriptions available.</td></tr>
        <%
            } else {
                for (Prescription p : prescriptions) {
        %>
            <tr>
                <td><%= p.getPrescriptionId() %></td>
                <td><%= p.getMedicineName() %></td>
                <td><%= p.getPrescribedTablets() %></td>
                <td colspan="2">
                    <form method="post" action="<%= request.getContextPath() %>/GiveMedicineController" class="d-flex">
                        <input type="hidden" name="detail_id" value="<%= p.getMedicineId() %>">
                        <input type="hidden" name="patient_id" value="<%= patientId %>">
                        <input type="number" name="quantity" class="form-control me-2" min="1" value="1" required>
                        <button type="submit" class="btn btn-success">Give Medicine</button>
                    </form>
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
