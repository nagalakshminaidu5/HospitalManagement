package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.AppointmentModel;
import com.utility.DB.DBConnection;

public class AppointmentDAO {
	Connection con=null;
	String status="fail";
	public boolean isSlotAvailable(int doctorId, String date, String time) {
        boolean available = true;
        try {
        	Connection con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "SELECT 1 FROM appointments " +
                            "WHERE doctor_id = ? " +
                            "AND appointment_date = ? " +
                            "AND status = 'Booked' " +
                            "AND ABS(TIMESTAMPDIFF(MINUTE, appointment_time, ?)) < 30"
            );
            ps.setInt(1, doctorId);
            ps.setString(2, date);
            ps.setString(3, time);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                available = false; // slot already booked
            }
            con.close();
        } catch (Exception e) {
            System.out.println(e);
        }
        return available;
    }
	public String bookAppointment(AppointmentModel am) {
		 try {
		        Connection con = new DBConnection().getConnection();

		        // Try insert directly, database will block duplicate
		        PreparedStatement ps = con.prepareStatement(
		            "INSERT INTO appointments(patient_id, doctor_id, appointment_date, appointment_time, purpose, status) VALUES(?,?,?,?,?,?)"
		        );
		        ps.setInt(1, am.getPatient_id());
		        ps.setInt(2, am.getDoctor_id());
		        ps.setString(3, am.getAppointment_date());
		        ps.setString(4, am.getAppointment_time());
		        ps.setString(5, am.getPurpose());
		        ps.setString(6, "Booked");

		        int n = ps.executeUpdate();
		        if (n > 0) {
		            return "success";
		        }

		    } catch (java.sql.SQLIntegrityConstraintViolationException e) {
		        // Slot already booked
		        return "slot_taken";
		    } catch (Exception e) {
		        System.out.println(e);
		        return "fail";
		    }

		    return "fail";
		}
		
	// Get all appointments for a patient
    public List<AppointmentModel> getAppointmentsByPatient(int patientId) {
        List<AppointmentModel> list = new ArrayList<>();
        try {
            con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT a.*, d.first_name, d.last_name FROM appointments a JOIN doctors d ON a.doctor_id=d.doctor_id WHERE a.patient_id = ? ORDER BY a.appointment_date DESC"
            );
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                AppointmentModel app = new AppointmentModel();
                app.setAppointment_id(rs.getInt("appointment_id"));
                app.setPatient_id(rs.getInt("patient_id"));
                app.setDoctor_id(rs.getInt("doctor_id"));
                app.setAppointment_date(rs.getString("appointment_date"));
                app.setAppointment_time(rs.getString("appointment_time"));
                app.setPurpose(rs.getString("purpose"));
                app.setStatus(rs.getString("status"));
                app.setDoctor_name(rs.getString("first_name") + " " + rs.getString("last_name")); // extra field in model
                list.add(app);
            }
            con.close();
        } catch (Exception e) {
            System.out.println(e);
        }
        return list;
    }
    public List<AppointmentModel> getAppointmentsByDoctor(int doctorId) {
        List<AppointmentModel> list = new ArrayList<>();
        try {
            Connection con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT a.*, p.first_name, p.last_name " +
                "FROM appointments a " +
                "JOIN patients p ON a.patient_id = p.patient_id " +
                "WHERE a.doctor_id = ? " +
                "ORDER BY a.appointment_date, a.appointment_time"
            );
            ps.setInt(1, doctorId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                AppointmentModel a = new AppointmentModel();
                a.setAppointment_id(rs.getInt("appointment_id"));
                a.setAppointment_date(rs.getString("appointment_date"));
                a.setAppointment_time(rs.getString("appointment_time"));
                a.setStatus(rs.getString("status"));
                a.setPatient_name(
                    rs.getString("first_name") + " " + rs.getString("last_name")
                );
                list.add(a);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}



