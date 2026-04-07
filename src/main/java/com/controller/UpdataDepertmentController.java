package com.controller;

import java.io.IOException;

import com.dao.DepartmentDAO;
import com.model.DepartmentModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class UpdataDepertmentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		DepartmentModel dm=new DepartmentModel();
		dm.setDepartment_id(Integer.parseInt(request.getParameter("department_id")));
		dm.setDepartment_name(request.getParameter("department_name"));
		dm.setLocation(request.getParameter("location"));
		DepartmentDAO dd=new DepartmentDAO();
		String status=dd.update(dm);
		if(status.equals("success")) {
			response.sendRedirect("departments.jsp");
		}else {
			response.sendRedirect("departments.jsp");
		}
		
	}

}
