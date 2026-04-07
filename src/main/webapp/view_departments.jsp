<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.dao.DepartmentDAO,com.model.DepartmentModel" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Departments</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>
<div class="container mt-4">

<%
    DepartmentDAO dao = new DepartmentDAO();
    List<DepartmentModel> list = dao.getAllDepartments();
%>

<h2>Departments List</h2>
<a href="patientPrescriptions.jsp" class="btn btn-success mb-3">
    Your Prescriptions
</a>
    <a href="index.jsp" class="btn btn-success mb-3">
        logout
    </a>


<table border="1" class="table table-hover table-striped">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Location</th>
        <th>Action</th>
    </tr>

<%
    for (DepartmentModel d : list) {
%>
<tr>
    <td><%= d.getDepartment_id() %></td>
    <td><%= d.getDepartment_name() %></td>
    <td><%= d.getLocation() %></td>
    <td>
        <a href="doctors.jsp?u=<%= d.getDepartment_id() %>"
           class="btn btn-sm btn-primary">
           View Doctors
        </a>
    </td>
</tr>
<%
    }
%>

</table>

</div>
</body>
</html>    