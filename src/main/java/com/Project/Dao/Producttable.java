package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.Project.Bean.Productbean;

public class Producttable {

	public boolean show(Productbean p) throws ClassNotFoundException, SQLException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		PreparedStatement ps=con.prepareStatement("select * from productlist");
		ps.setString(1, p.getProduct());
		ps.setString(2, p.getProduct_Name());
		ps.setString(3, p.getRating());
		ps.setString(4, p.getPrize());
		
		ResultSet set=ps.executeQuery();
		
		if(set.next()) {
			return true;
		}
		
		return false;
		
	}


		
	}


