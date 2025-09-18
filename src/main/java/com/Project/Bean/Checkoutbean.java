package com.Project.Bean;

public class Checkoutbean {
	private String Full_Name;
	private String Address;
	private String Email;
	private String City;
	private String Pin_Code;
	private String Phone_Number;
	private String Image_Name;
	private String Total;
	private String Payment_Option;
	
	
	public Checkoutbean(String full_Name, String address, String email, String city, String pin_Code,
			String phone_Number, String image_Name, String total, String payment_Option) {
		super();
		Full_Name = full_Name;
		Address = address;
		Email = email;
		City = city;
		Pin_Code = pin_Code;
		Phone_Number = phone_Number;
		Image_Name = image_Name;
		Total = total;
		Payment_Option = payment_Option;
	}

	public String getImage_Name() {
		return Image_Name;
	}

	public void setImage_Name(String image_Name) {
		Image_Name = image_Name;
	}

	public String getTotal() {
		return Total;
	}

	public void setTotal(String total) {
		Total = total;
	}

	public String getFull_Name() {
		return Full_Name;
	}
	
	
	public String getEmail() {
		return Email;
	}

	public void setEmail(String email) {
		Email = email;
	}

	public Checkoutbean() {
		// TODO Auto-generated constructor stub
	}

	public void setFull_Name(String full_Name) {
		Full_Name = full_Name;
	}
	public String getAddress() {
		return Address;
	}
	public void setAddress(String address) {
		Address = address;
	}
	public String getCity() {
		return City;
	}
	public void setCity(String city) {
		City = city;
	}
	public String getPin_Code() {
		return Pin_Code;
	}
	public void setPin_Code(String pin_Code) {
		Pin_Code = pin_Code;
	}
	public String getPhone_Number() {
		return Phone_Number;
	}
	public void setPhone_Number(String phone_Number) {
		Phone_Number = phone_Number;
	}
	public String getPayment_Option() {
		return Payment_Option;
	}
	public void setPayment_Option(String payment_Option) {
		Payment_Option = payment_Option;
	}
	
}
