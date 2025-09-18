package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.Project.Bean.Productbean;

public class Deleteproductdao {

	public boolean Deleteproduct(Productbean p) throws ClassNotFoundException, SQLException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("delete from productlist where Product=?");
		ps.setString(1, p.getProduct());
		int res=ps.executeUpdate();
		System.out.println(res);
		
		if(res>0) {
			return true;
		}else {
			return false;
		}
	}

		
	}


