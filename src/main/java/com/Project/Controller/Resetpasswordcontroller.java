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
import com.Project.Dao.ForgotpasswordDao;

/**
 * Servlet implementation class Resetpasswordcontroller
 */
@WebServlet("/Resetpasswordcontroller")
public class Resetpasswordcontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Resetpasswordcontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String Password =request.getParameter("Password");
		String Confirm_password =request.getParameter("Confirm_password");
		System.out.println(Password);
		System.out.println(Confirm_password);
		if(Password.equals(Confirm_password)) {
			HttpSession session = request.getSession();
			String Email =(String) session.getAttribute("Email");
			
			UserbeanP u = new UserbeanP();
			u.setPassword(Password);
			u.setConfirm_password(Confirm_password);
			u.setEmail(Email);
			
			ForgotpasswordDao f = new ForgotpasswordDao();
			
			try {
				boolean status=f.forget(u);
				if(status==true) {
					RequestDispatcher rd= request.getRequestDispatcher("Ecommerce_Login.jsp");
					rd.forward(request, response);
					
				}else {
					RequestDispatcher rd= request.getRequestDispatcher("ResetPassword.jsp");
					rd.forward(request, response);
				}
			} catch (ClassNotFoundException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		

		doGet(request, response);
	}

}
