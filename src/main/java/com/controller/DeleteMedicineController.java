package com.controller;

import java.io.IOException;

import com.dao.PharmacyDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class DeleteMedicineController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 HttpSession session = request.getSession(false);
		if(session == null || session.getAttribute("pharmacy") == null) {
            response.sendRedirect("pharmacy_login.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            PharmacyDAO dao = new PharmacyDAO();
            boolean success = dao.deleteMedicine(id);

            if(success) {
                response.sendRedirect("view_medicines.jsp?msg=deleted");
            } else {
                response.sendRedirect("view_medicines.jsp?msg=error");
            }

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("view_medicines.jsp?msg=error");
        }
	}

}

