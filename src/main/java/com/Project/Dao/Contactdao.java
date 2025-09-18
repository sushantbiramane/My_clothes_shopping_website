package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.Project.Bean.Contactbean;
import com.Project.Bean.Contactbean;

public class Contactdao {

	public boolean Contact(Contactbean c) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("insert into contacttable(Your_Name,Email,Subject,Message) values(?,?,?,?)");
		ps.setString(1, c.getYour_Name());
		ps.setString(2, c.getEmail());
		ps.setString(3, c.getSubject());
		ps.setString(4, c.getMessage());
		
		int res=ps.executeUpdate();
		System.out.println(res);
		if(res>0) {
			return true;
		}
		else {
			return false;
		}

	}
	public ArrayList<Contactbean> show() throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("select * from contacttable");
		ResultSet set=ps.executeQuery();
		ArrayList <Contactbean> arr= new ArrayList<>();
		while(set.next()) {
			arr.add(new Contactbean(set.getString(1),set.getString(2),set.getString(3),set.getString(4)));
		}
		return arr;
		}

}
