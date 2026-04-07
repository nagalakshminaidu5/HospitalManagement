package com.controller;

import java.io.IOException;
import java.sql.Date;

import com.dao.PharmacyDAO;
import com.model.Medicine;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class UpdataMedicineController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 try {
	            int id = Integer.parseInt(request.getParameter("medicine_id"));
	            String name = request.getParameter("medicine_name");
	            int stock = Integer.parseInt(request.getParameter("stock"));
	            double price = Double.parseDouble(request.getParameter("price"));
	            Date expiry = Date.valueOf(request.getParameter("expiry_date"));
	            Medicine med = new Medicine();
	            med.setMedicine_id(id);
	            med.setMedicine_name(name);
	            med.setStock(stock);
	            med.setPrice(price);
	            med.setExpiry_date(expiry);
	            PharmacyDAO dao = new PharmacyDAO();
	            boolean success = dao.updateMedicine(med);
	            if(success){
	                response.sendRedirect("view_medicines.jsp?msg=updated");
	            } else {
	                response.sendRedirect("view_medicines.jsp?msg=error");
	            }
	        } catch(Exception e){
	            e.printStackTrace();
	            response.sendRedirect("view_medicines.jsp?msg=error");
	        }
	}
}

