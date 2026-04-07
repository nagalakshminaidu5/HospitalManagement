<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.PharmacyStaff" %>
<%@ page import="com.model.PatientsModel" %>
<%@ page import="com.dao.PatientDAO" %>
<%@ page import="java.util.List" %>
<%@ page session="true" %>

<%
    // 1. Session check for pharmacy staff
    PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");
    if (staff == null) {
        response.sendRedirect("pharmacy_login.jsp");
        return;
    }

    // 2. Fetch all patients
    PatientDAO dao = new PatientDAO();
    List<PatientsModel> patients = dao.getPatientsWithCompletedAppointments();

%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patients List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h3 class="mb-4">Patients List</h3>
    <a href="pharmacy_dashboard.jsp" class="btn btn-secondary mb-3">← Back</a>
    <div class="card shadow">
        <div class="card-body">
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Age</th>
                        <th>Gender</th>
                        <th>Contact</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    if (patients == null || patients.isEmpty()) {
                %>
                    <tr>
                        <td colspan="6" class="text-center">No patients found</td>
                    </tr>
                <%
                    } else {
                        for (PatientsModel p : patients) {
                %>
                    <tr>
                        <td><%= p.getPatient_id() %></td>
                        <td><%= p.getFirst_name() + " " + p.getLast_name() %></td>
                        <td><%= p.getAge() %></td>
                        <td><%= p.getGender() %></td>
                        <td><%= p.getContact_number() %></td>
                        <td>
                            <a href="ViewPrescriptionsController?patient_id=<%= p.getPatient_id() %>" class="btn btn-primary btn-sm">
                                View Prescriptions
                            </a>
                            
                        </td>
                    </tr>
                <%
                        }
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
