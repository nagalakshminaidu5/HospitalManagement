package com.model;

import java.sql.Date;

public class AppointmentModel {
	private int appointment_id;
	private int patient_id;
	private int doctor_id;
	private String appointment_date;
	private String appointment_time;
	private String purpose;
	private String status;
	private String doctor_name;
	private String patient_name;  // extra field for doctor view

	public String getPatient_name() {
	    return patient_name;
	}

	public void setPatient_name(String patient_name) {
	    this.patient_name = patient_name;
	}

	public String getDoctor_name() {
		return doctor_name;
	}

	public void setDoctor_name(String doctor_name) {
		this.doctor_name = doctor_name;
	}

	public AppointmentModel() {
	}

	public AppointmentModel(int appointment_id, int patient_id, int doctor_id, String appointment_date,
			String appointment_time, String purpose, String status) {
		this.appointment_id = appointment_id;
		this.patient_id = patient_id;
		this.doctor_id = doctor_id;
		this.appointment_date = appointment_date;
		this.appointment_time = appointment_time;
		this.purpose = purpose;
		this.status = status;
	}

	public int getAppointment_id() {
		return appointment_id;
	}

	public void setAppointment_id(int appointment_id) {
		this.appointment_id = appointment_id;
	}

	public int getPatient_id() {
		return patient_id;
	}

	public void setPatient_id(int patient_id) {
		this.patient_id = patient_id;
	}

	public int getDoctor_id() {
		return doctor_id;
	}

	public void setDoctor_id(int doctor_id) {
		this.doctor_id = doctor_id;
	}

	public String getAppointment_date() {
		return appointment_date;
	}

	public void setAppointment_date(String appointment_date) {
		this.appointment_date = appointment_date;
	}

	public String getAppointment_time() {
		return appointment_time;
	}

	public void setAppointment_time(String appointment_time) {
		this.appointment_time = appointment_time;
	}

	public String getPurpose() {
		return purpose;
	}

	public void setPurpose(String purpose) {
		this.purpose = purpose;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

}



    