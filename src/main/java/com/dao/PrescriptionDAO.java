package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.PrescriptionModel;
import com.utility.DB.DBConnection;

public class PrescriptionDAO {
	 public List<PrescriptionModel> getPatientPrescriptions(int patientId) {

	        List<PrescriptionModel> list = new ArrayList<>();

	        try {
	        	Connection con = new DBConnection().getConnection();
				PreparedStatement ps = con.prepareStatement(
	                "SELECT a.appointment_id, " +
	                "d.first_name AS doctor_name, " +
	                "ad.problem_description, " +
	                "ad.prescribed_tablets, " +
	                "ad.updated_at " +
	                "FROM appointments a " +
	                "JOIN appointment_details ad ON a.appointment_id = ad.appointment_id " +
	                "JOIN doctors d ON a.doctor_id = d.doctor_id " +
	                "WHERE a.patient_id = ? " +
	                "AND a.status = 'Completed' " +
	                "AND ad.status = 'Completed'");

	            ps.setInt(1, patientId);

	            ResultSet rs = ps.executeQuery();

	            while (rs.next()) {
	                PrescriptionModel p = new PrescriptionModel();
	                p.setAppointmentId(rs.getInt("appointment_id"));
	                p.setDoctorName(rs.getString("doctor_name"));
	                p.setProblemDescription(rs.getString("problem_description"));
	                p.setPrescribedTablets(rs.getString("prescribed_tablets"));
	                p.setUpdatedAt(rs.getTimestamp("updated_at"));

	                list.add(p);
	            }

	            con.close();

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return list;
	    }
	
	

}
