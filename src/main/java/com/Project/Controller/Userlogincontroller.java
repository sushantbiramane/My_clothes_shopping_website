package com.Project.Controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Project.Bean.UserbeanP;
import com.Project.Dao.Userlogindao;

/**
 * Servlet implementation class Userlogincontroller
 */
@WebServlet("/Userlogincontroller")
public class Userlogincontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Userlogincontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String Email =request.getParameter("Email");
		String Password =request.getParameter("Password");
		
		UserbeanP u=new UserbeanP();
		u.setEmail(Email);
		u.setPassword(Password);
		
		Userlogindao ud=new Userlogindao();
		
		if(Email.equals("sb@gmail.com")&& Password.equals("1236")) {
			RequestDispatcher rd= request.getRequestDispatcher("admin.jsp");
			rd.forward(request, response);
		}else {
		try {
			
			boolean status=ud.check(u);
			if (status==true) {
				HttpSession session = request.getSession();
				session.setAttribute("Email", u.getEmail());
				session.setAttribute("name", u.getFirst_name());
				session.setAttribute("phone", u.getMobile_number());
				RequestDispatcher rd= request.getRequestDispatcher("index.jsp");
				rd.forward(request, response);
				
			}else {
				RequestDispatcher rd= request.getRequestDispatcher("Ecommerce_Registration.jsp");
				rd.forward(request, response);
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
