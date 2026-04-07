package com.controller;

import java.io.IOException;

import com.dao.PharmacyDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DeleteStaffController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		int staff_id = Integer.parseInt(request.getParameter("staff_id"));

		
		  String idParam = request.getParameter("staff_id");

		    if (idParam != null && !idParam.isEmpty()) {
		        int staff_id = Integer.parseInt(idParam);

		        PharmacyDAO dao = new PharmacyDAO();
		        boolean deleted = dao.deleteStaff(staff_id);

		        if (deleted) {
		            response.sendRedirect("managestaff.jsp?msg=deleted");
		        } else {
		            response.sendRedirect("managestaff.jsp?error=fail");
		        }
		    } else {
		        response.sendRedirect("managestaff.jsp?error=invalid");
		    }
	}

}

