package com.Project.Bean;

public class Cartbean {
	private String Product_img;
	private String Product_name;
	private String Price;
	private String Quantity;
	private String Size;
	private String User;
	
	public String getProduct_img() {
		return Product_img;
	}
	
	public Cartbean(String product_img, String product_name, String price, String quantity, String size, String user) {
		super();
		Product_img = product_img;
		Product_name = product_name;
		Price = price;
		Quantity = quantity;
		Size = size;
		User = user;
	}

	public Cartbean() {
		super();
		// TODO Auto-generated constructor stub
	}

	public void setProduct_img(String product_img) {
		Product_img = product_img;
	}
	public String getProduct_name() {
		return Product_name;
	}
	public void setProduct_name(String product_name) {
		Product_name = product_name;
	}
	public String getPrice() {
		return Price;
	}
	public void setPrice(String price) {
		Price = price;
	}
	public String getQuantity() {
		return Quantity;
	}
	public void setQuantity(String quantity) {
		Quantity = quantity;
	}
	public String getSize() {
		return Size;
	}
	public void setSize(String size) {
		Size = size;
	}
	public String getUser() {
		return User;
	}
	public void setUser(String user) {
		User = user;
	}
	
}
