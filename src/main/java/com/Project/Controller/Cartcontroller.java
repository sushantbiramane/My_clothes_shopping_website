package com.Project.Controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Project.Bean.Cartbean;
import com.Project.Dao.Cartdao;

/**
 * Servlet implementation class Cartcontroller
 */
@WebServlet("/Cartcontroller")
public class Cartcontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Cartcontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	
		String Product_img =request.getParameter("Product_img");
		System.out.println(Product_img);
		String Product_name =request.getParameter("Product_name");
		String Price =request.getParameter("Price");
		String Quantity =request.getParameter("Quantity");
		String Size =request.getParameter("Size");
		String User =request.getParameter("User");
		
		Cartbean c = new Cartbean();
		c.setProduct_img(Product_img);
		c.setProduct_name(Product_name);
		c.setPrice(Price);
		c.setQuantity(Quantity);
		c.setSize(Size);
		c.setUser(User);
		
		Cartdao cd= new Cartdao();
		try {
			String s=cd.Checkproduct(c);
			System.out.println(s);
			if(s!=null) {
				boolean s1=cd.update(c,s);
				System.out.println(s1);
			}else {
				System.out.println("in if");
			cd.insert(c);
			}
			response.sendRedirect("Showcartcontroller");
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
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
		System.out.println("in post");
		doGet(request, response);
	}

}
