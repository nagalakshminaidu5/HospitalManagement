package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.dao.DepartmentDAO;
import com.model.DepartmentModel;


@WebServlet("/AddDepartmentController")
public class AddDepartmentController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String department_name=request.getParameter("department_name");
		String location=request.getParameter("location");
		DepartmentModel dm=new DepartmentModel();
		dm.setDepartment_name(department_name);
		dm.setLocation(location);
		DepartmentDAO dd=new DepartmentDAO();
		String status=dd.addDepartment(dm);
		if(status.equals("success")) {
			System.out.println("insertion successful!!!!");
			RequestDispatcher rd= request.getRequestDispatcher("departments.jsp");
			rd.forward(request, response);
		}else {
			System.out.println("somthing went wrong");
			RequestDispatcher rd= request.getRequestDispatcher("departments.jsp");
			rd.forward(request, response);
		}
		
		
	}

}
