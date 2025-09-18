package com.Project.Dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.Project.Bean.Cartbean;
import com.insert.bean.Userbean;

public class Cartdeletedao {
	

		public boolean Delete(Cartbean c) throws ClassNotFoundException, SQLException {
			Class.forName("com.mysql.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/collegeproject","root","root");
			
			PreparedStatement ps=con.prepareStatement("delete from carttable where Product_img=?");
			ps.setString(1, c.getProduct_img());
			int res=ps.executeUpdate();
			System.out.println(res);
			
			if(res>0) {
				return true;
			}else {
				return false;
			}
		}

	}

