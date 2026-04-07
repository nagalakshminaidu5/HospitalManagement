<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true"%>
<%@ page import="com.model.PharmacyStaff"%>
<%
PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");
if(staff == null){
    response.sendRedirect("pharmacy_login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pharmacy Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="#">Pharmacy Dashboard</a>
        <div class="ms-auto">
            <span class="navbar-text text-white me-3">Hello, <%= staff.getName() %></span>
            <a href="pharmacy_login.jsp" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row g-4">
        <div class="col-md-4">
        
            <a href="ViewPrescriptionsController" class="btn btn-success w-100 py-3">View Prescriptions</a>
        </div>
        <div class="col-md-4">
            <a href="view_medicines.jsp" class="btn btn-info w-100 py-3">Manage Medicines</a>
        </div>
    </div>
</div>
</body>
</html>
    