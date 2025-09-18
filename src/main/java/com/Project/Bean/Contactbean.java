package com.Project.Bean;

public class Contactbean {
	private String Your_Name;
	private String Email;
	private String Subject;
	private String Message;
	public String getYour_Name() {
		return Your_Name;
	}
	public Contactbean(String your_Name, String email, String subject, String message) {
		super();
		Your_Name = your_Name;
		Email = email;
		Subject = subject;
		Message = message;
	}
	public Contactbean() {
		// TODO Auto-generated constructor stub
	}
	
	public void setYour_Name(String your_Name) {
		Your_Name = your_Name;
	}
	public String getEmail() {
		return Email;
	}
	public void setEmail(String email) {
		Email = email;
	}
	public String getSubject() {
		return Subject;
	}
	public void setSubject(String subject) {
		Subject = subject;
	}
	public String getMessage() {
		return Message;
	}
	public void setMessage(String message) {
		Message = message;
	}
}
