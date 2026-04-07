package com.model;

public class DoctorModel {

	private int doctor_id;
	private String username;
	private String password;
	private String first_name;
	private String last_name;
	private String specialty;
	private String qualification;
	private int experience;
	private String gender;
	private String contact_number;
	private String email;

	private String department_name;

	public String getDepartment_name() { return department_name; }
	public void setDepartment_name(String department_name) { this.department_name = department_name; }

	
	public DoctorModel() {
	}

	public DoctorModel(int doctor_id, String username, String password, String first_name, String last_name,
			String specialty, String qualification, int experience, String gender, String contact_number, String email) {
		this.doctor_id = doctor_id;
		this.username = username;
		this.password = password;
		this.first_name = first_name;
		this.last_name = last_name;
		this.specialty = specialty;
		this.qualification = qualification;
		this.experience = experience;
		this.gender = gender;
		this.contact_number = contact_number;
		this.email = email;
	}

	public int getDoctor_id() {
		return doctor_id;
	}

	public void setDoctor_id(int doctor_id) {
		this.doctor_id = doctor_id;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getFirst_name() {
		return first_name;
	}

	public void setFirst_name(String first_name) {
		this.first_name = first_name;
	}

	public String getLast_name() {
		return last_name;
	}

	public void setLast_name(String last_name) {
		this.last_name = last_name;
	}

	public String getSpecialty() {
		return specialty;
	}

	public void setSpecialty(String specialty) {
		this.specialty = specialty;
	}

	public String getQualification() {
		return qualification;
	}

	public void setQualification(String qualification) {
		this.qualification = qualification;
	}

	public int getExperience() {
		return experience;
	}

	public void setExperience(int experience) {
		this.experience = experience;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getContact_number() {
		return contact_number;
	}

	public void setContact_number(String contact_number) {
		this.contact_number = contact_number;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

}
