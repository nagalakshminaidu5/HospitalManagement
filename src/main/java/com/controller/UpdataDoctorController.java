package com.controller;

import java.io.IOException;

import com.dao.DoctorDAO;
import com.model.DoctorModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class UpdataDoctorController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int doctorId = Integer.parseInt(request.getParameter("doctor_id"));
        int departmentId = Integer.parseInt(request.getParameter("department_id")); // IMPORTANT

        DoctorModel dm = new DoctorModel();
        dm.setDoctor_id(doctorId);
        dm.setUsername(request.getParameter("username"));
        dm.setPassword(request.getParameter("password"));
        dm.setFirst_name(request.getParameter("first_name"));
        dm.setLast_name(request.getParameter("last_name"));
        dm.setSpecialty(request.getParameter("specialty"));
        dm.setQualification(request.getParameter("qualification"));
        dm.setExperience(Integer.parseInt(request.getParameter("experience")));
        dm.setGender(request.getParameter("gender"));
        dm.setContact_number(request.getParameter("contact_number"));
        dm.setEmail(request.getParameter("email"));

        // 2️⃣ Update doctor
        DoctorDAO dao = new DoctorDAO();
        String status = dao.updateDoctor(dm);

        // 3️⃣ Redirect (ONLY ONCE)
        if ("success".equals(status)) {
            response.sendRedirect(
                request.getContextPath() + "/ViewDoctorController?u=" + departmentId
            );
            return;
        } else {
            response.sendRedirect(
                request.getContextPath() + "/edit_doctor.jsp?id=" + doctorId
            );
            return;
        }
    }

}

