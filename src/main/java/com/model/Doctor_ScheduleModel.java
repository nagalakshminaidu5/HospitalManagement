package com.model;
import java.sql.Time;
public class Doctor_ScheduleModel {
	
	private int schedule_id;
	private int doctor_id;
	private String day_of_week;
	private String start_time;
	private String end_time;

	public Doctor_ScheduleModel() {
	}

	public Doctor_ScheduleModel(int schedule_id, int doctor_id, String day_of_week, String start_time, String end_time) {
		this.schedule_id = schedule_id;
		this.doctor_id = doctor_id;
		this.day_of_week = day_of_week;
		this.start_time = start_time;
		this.end_time = end_time;
	}

	public int getSchedule_id() {
		return schedule_id;
	}

	public void setSchedule_id(int schedule_id) {
		this.schedule_id = schedule_id;
	}

	public int getDoctor_id() {
		return doctor_id;
	}

	public void setDoctor_id(int doctor_id) {
		this.doctor_id = doctor_id;
	}

	public String getDay_of_week() {
		return day_of_week;
	}

	public void setDay_of_week(String day_of_week) {
		this.day_of_week = day_of_week;
	}

	public String getStart_time() {
		return start_time;
	}

	public void setStart_time(String start_time) {
		this.start_time = start_time;
	}

	public String getEnd_time() {
		return end_time;
	}

	public void setEnd_time(String end_time) {
		this.end_time = end_time;
	}
}


	   
	    