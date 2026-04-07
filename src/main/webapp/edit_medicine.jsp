<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.PharmacyStaff"%>
<%@ page import="com.model.Medicine"%>
<%@ page import="com.dao.PharmacyDAO"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page session="true"%>

<%
    // Session check
    PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");
    if(staff == null){
        response.sendRedirect("pharmacy_login.jsp");
        return;
    }

    // Get medicine ID from request
    int id = Integer.parseInt(request.getParameter("id"));
    PharmacyDAO dao = new PharmacyDAO();
    Medicine med = dao.getMedicineById(id); // use DAO method

    if(med == null){
        response.sendRedirect("view_medicines.jsp");
        return;
    }

    // Format date for HTML input
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    String expiryDate = sdf.format(med.getExpiry_date());
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Medicine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h3 class="mb-4">Edit Medicine</h3>
    <a href="view_medicines.jsp" class="btn btn-secondary mb-3">← Back</a>

    <div class="card shadow">
        <div class="card-body">
            <form method="post" action="UpdateMedicineController">
                <input type="hidden" name="medicine_id" value="<%= med.getMedicine_id() %>">

                <div class="row g-3">
                    <div class="col-md-3">
                        <input type="text" name="medicine_name" class="form-control"
                               value="<%= med.getMedicine_name() %>" placeholder="Medicine Name" required>
                    </div>
                    <div class="col-md-2">
                        <input type="number" name="stock" class="form-control"
                               value="<%= med.getStock() %>" placeholder="Stock" required>
                    </div>
                    <div class="col-md-2">
                        <input type="number" step="0.01" name="price" class="form-control"
                               value="<%= med.getPrice() %>" placeholder="Price" required>
                    </div>
                    <div class="col-md-3">
                        <input type="date" name="expiry_date" class="form-control"
                               value="<%= expiryDate %>" required>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-primary w-100">Update</button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
