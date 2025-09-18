package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.Project.Bean.Productbean;
import com.Project.Bean.UserbeanP;

public class Productdao {

	public boolean insert(Productbean p) throws SQLException, ClassNotFoundException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("insert into productlist(Product,Product_Name,Rating,Prize) values(?,?,?,?)");
		ps.setString(1, p.getProduct());
		ps.setString(2, p.getProduct_Name());
		ps.setString(3, p.getRating());
		ps.setString(4, p.getPrize());
		
		int res=ps.executeUpdate();
		System.out.println(res);
		if(res>0) {
			return true;
		}
		else {
			return false;
		}
		
	}
	public ArrayList<Productbean> show() throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("select * from productlist");
		ResultSet set=ps.executeQuery();
		ArrayList <Productbean> arr= new ArrayList<>();
		while(set.next()) {
			arr.add(new Productbean(set.getString(1),set.getString(2),set.getString(3),set.getString(4)));
		}
		return arr;
		}


}
