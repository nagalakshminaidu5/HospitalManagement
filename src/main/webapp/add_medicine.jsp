<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.PharmacyStaff"%>
<%@ page session="true"%>

<%
    // Session check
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
    <title>Add New Medicine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h3 class="mb-4">Add New Medicine</h3>
    <a href="view_medicines.jsp" class="btn btn-secondary mb-3">← Back</a>

    <div class="card shadow">
        <div class="card-body">
            <form method="post" action="AddMedicineController">
                <div class="row g-3">
                    <div class="col-md-3">
                        <input type="text" name="medicine_name" class="form-control" placeholder="Medicine Name" required>
                    </div>
                    <div class="col-md-2">
                        <input type="number" name="stock" class="form-control" placeholder="Stock" required>
                    </div>
                    <div class="col-md-2">
                        <input type="number" step="0.01" name="price" class="form-control" placeholder="Price" required>
                    </div>
                    <div class="col-md-3">
                        <input type="date" name="expiry_date" class="form-control" required>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-success w-100">Add</button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
