package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.AppointmentDetailModel;
import com.utility.DB.DBConnection;

public class DoctorPrescriptionDAO {
	public AppointmentDetailModel getPrescriptionByAppointment(int appointmentId) {
        AppointmentDetailModel details = null;
        try {
            Connection con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT a.appointment_date, a.appointment_time, p.first_name AS patient_name, d.problem_description, d.prescribed_tablets " +
                "FROM appointments a " +
                "JOIN appointment_details d ON a.appointment_id = d.appointment_id " +
                "JOIN patients p ON a.patient_id = p.patient_id " +
                "WHERE a.appointment_id=?"
            );
            ps.setInt(1, appointmentId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                details = new AppointmentDetailModel();
                details.setAppointment_date(rs.getString("appointment_date"));
                details.setAppointment_time(rs.getString("appointment_time"));
                details.setPatient_name(rs.getString("patient_name"));
                details.setProblem_description(rs.getString("problem_description"));
                details.setPrescribed_tablets(rs.getString("prescribed_tablets"));
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return details;
    }
}



