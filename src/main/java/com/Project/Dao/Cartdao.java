package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.Project.Bean.Cartbean;
import com.Project.Bean.Contactbean;

public class Cartdao {

	public boolean insert(Cartbean c) throws ClassNotFoundException, SQLException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("insert into carttable(Product_img,Product_name,Price,Quantity,Size,User) values(?,?,?,?,?,?)");
		
		ps.setString(1, c.getProduct_img());
		ps.setString(2, c.getProduct_name());
		ps.setString(3, c.getPrice());
		ps.setString(4, c.getQuantity());
		ps.setString(5, c.getSize());
		ps.setString(6, c.getUser());
		
		int res=ps.executeUpdate();
		System.out.println(res);
		if(res>0) {
			return true;
		}
		else {
			return false;
		}
	}

	public ArrayList<Cartbean> show() throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("select * from carttable");
		ResultSet set=ps.executeQuery();
		ArrayList <Cartbean> arr= new ArrayList<>();
		while(set.next()) {
			arr.add(new Cartbean(set.getString(1),set.getString(2),set.getString(3),set.getString(4),set.getString(5),set.getString(6)));
		}
		return arr;
		}
	
	public boolean update(Cartbean cb,String quantity) throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("update  carttable set Quantity=? where Product_img=? and User=?");
		int q=Integer.parseInt(cb.getQuantity())+Integer.parseInt(quantity);
		String price=String.valueOf(q);
		ps.setString(1, price);
		ps.setString(2, cb.getProduct_img());
		ps.setString(3, cb.getUser());
		int set=ps.executeUpdate();
		
		if (set>0) {
			return true;
		}
		return false; 
	}
	public String Checkproduct(Cartbean cb) throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("select * from carttable where Product_name=? and User=?");
		
		ps.setString(1, cb.getProduct_name());
		ps.setString(2, cb.getUser());
		ResultSet rs =ps.executeQuery();
		if(rs.next()) {
			String quantity=rs.getString(4);
			return quantity;
		}
		return null;
}
}
