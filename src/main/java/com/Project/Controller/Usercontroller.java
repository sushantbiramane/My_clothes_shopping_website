package com.Project.Controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Project.Bean.UserbeanP;
import com.Project.Dao.Userdao;
import com.insert.bean.Userbean;

/**
 * Servlet implementation class Usercontroller
 */
@WebServlet("/Usercontroller")
public class Usercontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * Default constructor. 
     */
    public Usercontroller() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String First_name =request.getParameter("First_name");
		String Last_name =request.getParameter("Last_name");
		String Mobile_number =request.getParameter("Mobile_number");
		String Email =request.getParameter("Email");
		String Password =request.getParameter("Password");
		String Confirm_Password =request.getParameter("Confirm_Password");
		
		if(Password.equals(Confirm_Password)) {
		UserbeanP u=new UserbeanP();
		
		u.setFirst_name(First_name);
		u.setLast_name(Last_name);
		u.setMobile_number(Mobile_number);
		u.setEmail(Email);
		u.setPassword(Password);
		u.setConfirm_password(Confirm_Password);
		
		Userdao u1 = new Userdao();
		try {
			boolean status= u1.insert(u);
			if(status==true) {
				
				RequestDispatcher rd= request.getRequestDispatcher("Ecommerce_Login.jsp");
				rd.forward(request, response);
			}
			else {
				RequestDispatcher rd= request.getRequestDispatcher("Error.jsp");
				rd.forward(request, response);
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		}else {
			
			RequestDispatcher rp = request.getRequestDispatcher("Error.jsp");
			rp.forward(request, response);
			
		}
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
