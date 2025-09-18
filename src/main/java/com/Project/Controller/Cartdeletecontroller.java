package com.Project.Controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Project.Bean.Cartbean;
import com.Project.Dao.Cartdeletedao;
import com.insert.bean.Userbean;
import com.insert.dao.Deletedao;

/**
 * Servlet implementation class Cartdeletecontroller
 */
@WebServlet("/Cartdeletecontroller")
public class Cartdeletecontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Cartdeletecontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
    String Product_img = request.getParameter("Product_img");
		
		Cartbean c = new Cartbean();
		c.setProduct_img(Product_img);
		
		Cartdeletedao d = new Cartdeletedao();
		
		boolean status;
		try {
			status= d.Delete(c);
			
			System.out.println(status);
			
			 if (status) {
//				 RequestDispatcher rd = request.getRequestDispatcher("cart.jsp");
//		            response.sendRedirect("cart.jsp");  // Redirect if deletion is successful
				 
				 response.sendRedirect("Showcartcontroller");
		        } else {
		            RequestDispatcher rd = request.getRequestDispatcher("cart.jsp");
		            rd.forward(request, response);  // Forward if deletion fails
		        }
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
		doGet(request, response);
	}

}
