package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.DoctorDAO;
import com.model.DoctorModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ViewDoctorController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 int departmentId = Integer.parseInt(request.getParameter("u"));
	        DoctorDAO dao = new DoctorDAO();
	        List<DoctorModel> doctorList = dao.getDoctorsByDepartment(departmentId);
	        request.setAttribute("doctorList", doctorList);
	        request.setAttribute("department_id", departmentId);
	        RequestDispatcher rd = request.getRequestDispatcher("view_doctors.jsp");
	        rd.forward(request, response);
	    }
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 doGet(request, response);
	}

}

