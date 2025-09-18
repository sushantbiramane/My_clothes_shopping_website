package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.Project.Bean.UserbeanP;

public class Userlogindao {

	public boolean check(UserbeanP u) throws SQLException, ClassNotFoundException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		PreparedStatement ps=con.prepareStatement("select * from registration where Email=? && Password=?");
		
		ps.setString(1, u.getEmail());
		ps.setString(2, u.getPassword());
	
		ResultSet set=ps.executeQuery();
		
		if(set.next()) {
		u.setFirst_name(set.getString(1));
		u.setMobile_number(set.getString(3));
			return true;
		}
		
		return false;
		
	}

}
