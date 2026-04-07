package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.AppointmentDetailModel;
import com.model.AppointmentModel;
import com.utility.DB.DBConnection;

public class DoctorAppointmentDAO {
	// Get all appointments for doctor
    public List<AppointmentModel> getAppointmentsByDoctor(int doctorId) {
        List<AppointmentModel> list = new ArrayList<>();
        try (Connection con = new DBConnection().getConnection()) {
            String sql = "SELECT a.*, p.first_name AS patient_fname, p.last_name AS patient_lname, a.status AS appointment_status " +
                         "FROM appointments a JOIN patients p ON a.patient_id = p.patient_id " +
                         "WHERE a.doctor_id = ? ORDER BY a.appointment_date, a.appointment_time";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                AppointmentModel am = new AppointmentModel();
                am.setAppointment_id(rs.getInt("appointment_id"));
                am.setPatient_id(rs.getInt("patient_id"));
                am.setDoctor_id(rs.getInt("doctor_id"));
                am.setAppointment_date(rs.getString("appointment_date"));
                am.setAppointment_time(rs.getString("appointment_time"));
                am.setPurpose(rs.getString("purpose"));
                am.setStatus(rs.getString("appointment_status"));
                am.setPatient_name(rs.getString("patient_fname") + " " + rs.getString("patient_lname"));
                list.add(am);
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get appointment details
    public AppointmentDetailModel getAppointmentDetails(int appointmentId) {
        AppointmentDetailModel details = null;
        try (Connection con = new DBConnection().getConnection()) {
            String sql = "SELECT * FROM appointment_details WHERE appointment_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, appointmentId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                details = new AppointmentDetailModel();
                details.setDetail_id(rs.getInt("detail_id"));
                details.setAppointment_id(rs.getInt("appointment_id"));
                details.setProblem_description(rs.getString("problem_description"));
                details.setPrescribed_tablets(rs.getString("prescribed_tablets"));
                details.setStatus(rs.getString("status"));
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return details;
    }

    // Save or update appointment details
    public boolean saveAppointmentDetails(AppointmentDetailModel details) {
        boolean success = false;
        try (Connection con = new DBConnection().getConnection()) {
            String sqlCheck = "SELECT detail_id FROM appointment_details WHERE appointment_id=?";
            PreparedStatement psCheck = con.prepareStatement(sqlCheck);
            psCheck.setInt(1, details.getAppointment_id());
            ResultSet rs = psCheck.executeQuery();
            if(rs.next()) {
                // Update existing
                String sqlUpdate = "UPDATE appointment_details SET problem_description=?, prescribed_tablets=?, status='Completed' WHERE appointment_id=?";
                PreparedStatement psUpdate = con.prepareStatement(sqlUpdate);
                psUpdate.setString(1, details.getProblem_description());
                psUpdate.setString(2, details.getPrescribed_tablets());
                psUpdate.setInt(3, details.getAppointment_id());
                int n = psUpdate.executeUpdate();
                success = n > 0;
            } else {
                // Insert new
                String sqlInsert = "INSERT INTO appointment_details (appointment_id, problem_description, prescribed_tablets, status) VALUES(?,?,?,?)";
                PreparedStatement psInsert = con.prepareStatement(sqlInsert);
                psInsert.setInt(1, details.getAppointment_id());
                psInsert.setString(2, details.getProblem_description());
                psInsert.setString(3, details.getPrescribed_tablets());
                psInsert.setString(4, "Completed");
                int n = psInsert.executeUpdate();
                success = n > 0;
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return success;
    }
    // appointment details update
    public AppointmentModel getAppointmentById(int appointmentId) {
        AppointmentModel a = null;
        try {
            Connection con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT a.*, p.first_name, p.last_name " +
                "FROM appointments a " +
                "JOIN patients p ON a.patient_id = p.patient_id " +
                "WHERE a.appointment_id = ?"
            );
            ps.setInt(1, appointmentId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                a = new AppointmentModel();
                a.setAppointment_id(rs.getInt("appointment_id"));
                a.setAppointment_date(rs.getString("appointment_date"));
                a.setAppointment_time(rs.getString("appointment_time"));
                a.setPurpose(rs.getString("purpose"));
                a.setStatus(rs.getString("status"));
                a.setPatient_name(
                    rs.getString("first_name") + " " + rs.getString("last_name")
                );
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return a;
    }
    
    public boolean completeAppointment(AppointmentDetailModel details) {
        try {
            Connection con = new DBConnection().getConnection();

            // 1. Insert details
            PreparedStatement ps1 = con.prepareStatement(
                "INSERT INTO appointment_details(appointment_id, problem_description, prescribed_tablets,status) VALUES(?,?,?,'Completed')"
            );
            ps1.setInt(1, details.getAppointment_id());
            ps1.setString(2, details.getProblem_description());
            ps1.setString(3, details.getPrescribed_tablets());
            ps1.executeUpdate();

            // 2. Update appointment status
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE appointments SET status='Completed' WHERE appointment_id=?"
            );
            ps2.setInt(1, details.getAppointment_id());
            ps2.executeUpdate();

            con.close();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

}
