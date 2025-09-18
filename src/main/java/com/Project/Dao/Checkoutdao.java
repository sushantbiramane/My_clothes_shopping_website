package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.Project.Bean.Checkoutbean;
import com.Project.Bean.Checkoutbean;

public class Checkoutdao {

	public boolean insert(Checkoutbean c) throws ClassNotFoundException, SQLException {
		
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("insert into checkout(Full_Name,Address,Email,City,Pin_Code,Phone_Number,Image_Name,Total,Payment_Option) values(?,?,?,?,?,?,?,?,?)");
		ps.setString(1, c.getFull_Name());
		ps.setString(2, c.getAddress());
		ps.setString(3, c.getEmail());
		ps.setString(4, c.getCity());
		ps.setString(5, c.getPin_Code());
		ps.setString(6, c.getPhone_Number());
		ps.setString(7, c.getImage_Name());
		ps.setString(8, c.getTotal());
		ps.setString(9, c.getPayment_Option());
		
		int res=ps.executeUpdate();
		System.out.println(res);
		if(res>0) {
			return true;
		}
		else {
			return false;
		}
		
	}

	public ArrayList<Checkoutbean> show(Checkoutbean c) throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
		
		PreparedStatement ps=con.prepareStatement("select * from checkout where Email=?");
		ps.setString(1, c.getEmail());
		ResultSet set=ps.executeQuery();
		ArrayList <Checkoutbean> arr= new ArrayList<>();
		while(set.next()) {
			arr.add(new Checkoutbean(set.getString(1),set.getString(2),set.getString(3),set.getString(4),set.getString(5),set.getString(6),set.getString(7),set.getString(8),set.getString(9)));
		}
		return arr;
		}

}
