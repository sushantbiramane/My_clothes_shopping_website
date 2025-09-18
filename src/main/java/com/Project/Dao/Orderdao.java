package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.Project.Bean.Orderbean;

public class Orderdao {

	public boolean show(Orderbean o) throws SQLException, ClassNotFoundException {
		
			
			Class.forName("com.mysql.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
			
			PreparedStatement ps=con.prepareStatement("insert into ordertable(Price,user,phone) values(?,?,?)");
			ps.setString(1, o.getPrice());
			ps.setString(2, o.getUser());
			ps.setString(3, o.getPhone());
			
			
			int i=ps.executeUpdate();
			
			if(i>0) {
				return true;
			}
			return false;
			
		
		
	}
	public boolean delete(String email) throws SQLException, ClassNotFoundException {
		
		
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("delete from carttable where User=?");
		ps.setString(1, email);
		
		
		int i=ps.executeUpdate();
		
		if(i>0) {
			return true;
		}
		return false;
		
	
	
}

}
