package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Doctor_ScheduleModel;
import com.utility.DB.DBConnection;

public class DoctorScheduleDAO {
	Connection con = null;
    public ResultSet getScheduleByDoctor(int doctor_id) {
        ResultSet rs = null;
        try {
            DBConnection dbc = new DBConnection();
            con = dbc.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "select * from doctor_schedule where doctor_id=?");

            ps.setInt(1, doctor_id);
            rs = ps.executeQuery();

        } catch (Exception e) {
            System.out.println(e);
        }
        return rs;
    }
    // 1️⃣ Get schedule list by doctor
    public List<Doctor_ScheduleModel> getScheduleByDoctorAndDay(
            int doctorId, String dayOfWeek) {

        List<Doctor_ScheduleModel> list = new ArrayList<>();

        String sql = "SELECT * FROM doctor_schedule WHERE doctor_id=? AND day_of_week=?";

        try (Connection con = new DBConnection().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, doctorId);
            ps.setString(2, dayOfWeek);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Doctor_ScheduleModel ds = new Doctor_ScheduleModel();
                ds.setSchedule_id(rs.getInt("schedule_id"));
                ds.setDoctor_id(rs.getInt("doctor_id"));
                ds.setDay_of_week(rs.getString("day_of_week"));
                ds.setStart_time(rs.getString("start_time"));
                ds.setEnd_time(rs.getString("end_time"));
                list.add(ds);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    
 // 2️⃣ Get department_id for a doctor (used for back button)
    public int getDepartmentIdByDoctor(int doctor_id) {
        int departmentId = 0;
        try {
            con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT department_id FROM doctor_department WHERE doctor_id = ?");
            ps.setInt(1, doctor_id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                departmentId = rs.getInt("department_id");
            }
            con.close();
        } catch (Exception e) {
            System.out.println(e);
        }
        return departmentId;
    }
}
