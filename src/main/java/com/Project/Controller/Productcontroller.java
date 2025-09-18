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

import com.Project.Bean.Productbean;
import com.Project.Bean.Productbean;
import com.Project.Dao.Productdao;
import com.Project.Dao.Userdao;

/**
 * Servlet implementation class Productcontroller
 */
@WebServlet("/Productcontroller")
public class Productcontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Productcontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		// TODO Auto-generated method stub
		if(request.getParameter("Product")!=null) {
		String Product =request.getParameter("Product");
		String Product_Name =request.getParameter("Product_Name");
		String Rating =request.getParameter("Rating");
		String Prize =request.getParameter("Prize");
		
		System.out.println(Product);
		Productbean p = new Productbean();
		p.setProduct(Product);
		p.setProduct_Name(Product_Name);
		p.setRating(Rating);
		p.setPrize(Prize);
		
		Productdao pd=new Productdao();
		try {
			boolean status=pd.insert(p);
			if(status==true) {
				
					Productdao u2 = new Productdao();
					ArrayList<Productbean> arr = u2.show();
					
					HttpSession session = request.getSession();
					session.setAttribute("userlist", arr);
					RequestDispatcher rd= request.getRequestDispatcher("Productlisttable.jsp");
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
			
			Productdao u2 = new Productdao();
			ArrayList<Productbean> arr;
			try {
				arr = u2.show();
				HttpSession session = request.getSession();
				session.setAttribute("userlist", arr);
				RequestDispatcher rd= request.getRequestDispatcher("Productlisttable.jsp");
				rd.forward(request, response);
			} catch (ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			
			
		}
		
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
