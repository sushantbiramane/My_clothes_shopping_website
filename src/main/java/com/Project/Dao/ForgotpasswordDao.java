package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.Project.Bean.UserbeanP;

public class ForgotpasswordDao {

	public boolean CheckMail(UserbeanP u) throws SQLException, ClassNotFoundException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps = con.prepareStatement("select * from registration where Email = ? ");
		ps.setString(1, u.getEmail());
		
		ResultSet rs = ps.executeQuery();
		
		if (rs.next()) {
			
			return true;
			
		} else {

			return false;
			
		}
	}

public boolean forget(UserbeanP u) throws ClassNotFoundException, SQLException {
	Class.forName("com.mysql.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps = con.prepareStatement("update registration set Password=?, Confirm_password=? where Email=?");
	    ps.setString(1, u.getPassword());
	    ps.setString(2, u.getConfirm_password());
		ps.setString(3, u.getEmail());
		
		
		 int rs=ps.executeUpdate();
		   if(rs>0) {
			   return true;
			   
		   }else {
			   return false;
			
			
		} 
}		
}
