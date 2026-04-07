package com.controller;

import java.io.IOException;

import com.dao.DoctorDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteDoctor")
public class DeleteDoctorServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int doctorId = Integer.parseInt(request.getParameter("id"));
		int departmentId = Integer.parseInt(request.getParameter("u"));

		DoctorDAO dao = new DoctorDAO();
		String status = dao.deleteDoctor(doctorId);

		if ("success".equals(status)) {
			response.sendRedirect(request.getContextPath() + "/ViewDoctorController?u=" + departmentId);
			return;
		} else {
			response.sendRedirect(request.getContextPath() + "/view_doctors.jsp");
			return;
		}

	}

}
