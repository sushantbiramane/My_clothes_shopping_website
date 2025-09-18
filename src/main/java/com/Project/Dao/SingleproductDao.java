package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.Project.Bean.Productbean;

public class SingleproductDao {

	public Productbean check(Productbean p) throws SQLException, ClassNotFoundException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		PreparedStatement ps=con.prepareStatement("select * from productlist where Product_Name=?");
		ps.setString(1, p.getProduct_Name());
		
		
		ResultSet set=ps.executeQuery();
		
		
		if(set.next()) {
			p.setProduct(set.getString(1));
			p.setRating(set.getString(3));
			p.setPrize(set.getString(4));

			return p;
		}
		return p;
		
	}
	}


