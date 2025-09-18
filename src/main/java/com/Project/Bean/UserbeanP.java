package com.Project.Bean;

public class UserbeanP {
	private String First_name;
	private String Last_name;
	private String Mobile_number;
	private String Email;
	private String Password;
	private String Confirm_password;
	
	public UserbeanP() {
		// TODO Auto-generated constructor stub
	}
	
	public UserbeanP(String first_name, String last_name, String mobile_number, String email, String password,
			String confirm_password) {
		super();
		First_name = first_name;
		Last_name = last_name;
		Mobile_number = mobile_number;
		Email = email;
		Password = password;
		Confirm_password = confirm_password;
	}

	public String getFirst_name() {
		return First_name;
	}
	public void setFirst_name(String first_name) {
		First_name = first_name;
	}
	public String getLast_name() {
		return Last_name;
	}
	public void setLast_name(String last_name) {
		Last_name = last_name;
	}
	public String getMobile_number() {
		return Mobile_number;
	}
	public void setMobile_number(String mobile_number) {
		Mobile_number = mobile_number;
	}
	public String getEmail() {
		return Email;
	}
	public void setEmail(String email) {
		Email = email;
	}
	public String getPassword() {
		return Password;
	}
	public void setPassword(String password) {
		Password = password;
	}
	public String getConfirm_password() {
		return Confirm_password;
	}
	public void setConfirm_password(String confirm_password) {
		Confirm_password = confirm_password;
	}
}
