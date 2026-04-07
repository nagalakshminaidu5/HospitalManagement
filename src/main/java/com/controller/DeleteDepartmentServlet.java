package com.controller;

import java.io.IOException;

import com.dao.DepartmentDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteDepartment")
public class DeleteDepartmentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String idParam = request.getParameter("id"); // get the String
		int department_id = Integer.parseInt(idParam); 
		DepartmentDAO dd=new DepartmentDAO();
		String status=dd.delete(department_id);
		if(status.equals("success")) {
			response.sendRedirect("departments.jsp");
		}else {
			response.sendRedirect("departments.jsp");
		}
	}

}




