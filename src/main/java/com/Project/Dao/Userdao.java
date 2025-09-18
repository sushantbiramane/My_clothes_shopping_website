package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.Project.Bean.UserbeanP;
import com.insert.bean.Userbean;



public class Userdao {
	public boolean insert(UserbeanP u) throws ClassNotFoundException, SQLException {
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("insert into registration(First_name,Last_name,Mobile_number,Email,Password,Confirm_password) values(?,?,?,?,?,?)");
		ps.setString(1, u.getFirst_name());
		ps.setString(2, u.getLast_name());
		ps.setString(3, u.getMobile_number());
		ps.setString(4, u.getEmail());
		ps.setString(5, u.getPassword());
		ps.setString(6, u.getConfirm_password());
		
		int res=ps.executeUpdate();
		System.out.println(res);
		if(res>0) {
			return true;
		}
		else {
			return false;
		}
		
		
	}
	public ArrayList<UserbeanP> show() throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("select * from registration");
		ResultSet set=ps.executeQuery();
		ArrayList <UserbeanP> arr= new ArrayList<>();
		while(set.next()) {
			arr.add(new UserbeanP(set.getString(1),set.getString(2),set.getString(3),set.getString(4),set.getString(5),set.getString(6)));
		}
		return arr;
		}

}
