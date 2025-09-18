package com.Project.Bean;

public class Productbean {
	private String Product;
	private String Product_Name;
	private String Rating;
	private String Prize;
	
	public String getProduct() {
		return Product;
	}
	
	public void setProduct(String product) {
		Product = product;
	}
	public String getProduct_Name() {
		return Product_Name;
	}
	public Productbean(String product, String product_Name, String rating, String prize) {
		super();
		Product = product;
		Product_Name = product_Name;
		Rating = rating;
		Prize = prize;
	}
	public Productbean() {
		// TODO Auto-generated constructor stub
	}

	public void setProduct_Name(String product_Name) {
		Product_Name = product_Name;
	}
	public String getRating() {
		return Rating;
	}
	public void setRating(String rating) {
		Rating = rating;
	}
	public String getPrize() {
		return Prize;
	}
	public void setPrize(String prize) {
		Prize = prize;
	}
}
