<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.PharmacyStaff"%>
<%@ page import="com.model.Medicine"%>
<%@ page import="com.dao.PharmacyDAO"%>
<%@ page import="java.sql.ResultSet"%>
<%@ page session="true"%>

<%
    // Session check
    PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");
    if(staff == null){
        response.sendRedirect("pharmacy_login.jsp");
        return;
    }

    PharmacyDAO dao = new PharmacyDAO();
    ResultSet rs = dao.getAllMedicines();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Medicines</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="#">Pharmacy Dashboard</a>
        <div class="ms-auto">
            <span class="navbar-text text-white me-3">Hello, <%= staff.getName() %></span>
            <a href="pharmacy_logout.jsp" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>
<div class="container mt-5">
    <h3 class="mb-4">Medicine Inventory</h3>
    <a href="pharmacy_dashboard.jsp" class="btn btn-secondary mb-3">← Back</a>

    <a href="add_medicine.jsp" class="btn btn-success mb-3">+ Add New Medicine</a>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Stock</th>
                <th>Price</th>
                <th>Expiry Date</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            try {
                while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("medicine_id") %></td>
                <td><%= rs.getString("medicine_name") %></td>
                <td><%= rs.getInt("stock") %></td>
                <td>$<%= rs.getDouble("price") %></td>
                <td><%= rs.getDate("expiry_date") %></td>
                <td>
                    <a href="edit_medicine.jsp?id=<%= rs.getInt("medicine_id") %>" class="btn btn-primary btn-sm">Edit</a>
                    <a href="DeleteMedicineController?id=<%= rs.getInt("medicine_id") %>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this medicine?');">Delete</a>
                </td>
            </tr>
        <%
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
