<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.dao.DoctorDAO,com.model.DoctorModel" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctors</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>
<div class="container mt-4">

<%
    int departmentId = Integer.parseInt(request.getParameter("u"));
    DoctorDAO dao = new DoctorDAO();
    List<DoctorModel> list = dao.getDoctorsByDepartment(departmentId);
%>

<h2>Doctors List</h2>

<table border="1" class="table table-hover table-striped">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Specialization</th>
        <th>Action</th>
    </tr>

<%
    for (DoctorModel d : list) {
%>
<tr>
    <td><%= d.getDoctor_id() %></td>
    <td><%= d.getFirst_name() %> <%= d.getLast_name() %></td>
    <td><%= d.getSpecialty() %></td>
    <td>
        <a href="schedule.jsp?doctor_id=<%= d.getDoctor_id() %>"
           class="btn btn-sm btn-success">View Schedule</a>
    </td>
</tr>
<%
    }
%>

</table>

<a href="view_departments.jsp" class="btn btn-secondary">Back to Departments</a>

</div>
</body>
</html>
    