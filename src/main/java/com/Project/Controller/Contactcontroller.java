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

import com.Project.Bean.Contactbean;
import com.Project.Bean.Productbean;
import com.Project.Dao.Contactdao;

/**
 * Servlet implementation class Contactcontroller
 */
@WebServlet("/Contactcontroller")
public class Contactcontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Contactcontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String Your_Name =request.getParameter("Your_Name");
		String Email =request.getParameter("Email");
		String Subject =request.getParameter("Subject");
		String Message =request.getParameter("Message");
		
		Contactbean c = new Contactbean();
		
		c.setYour_Name(Your_Name);
		c.setEmail(Email);
		c.setSubject(Subject);
		c.setMessage(Message);
		
		Contactdao c1 = new Contactdao();
		
		try {
			boolean status=c1.Contact(c);
			if(status==true) {
				Contactdao c2 = new Contactdao();
				ArrayList<Contactbean> arr = c2.show();
				
				HttpSession session = request.getSession();
				session.setAttribute("userlist", arr);
				RequestDispatcher rd= request.getRequestDispatcher("Contacttable.jsp");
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
