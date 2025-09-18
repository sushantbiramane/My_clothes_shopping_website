package com.Project.Controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Project.Bean.Productbean;
import com.Project.Dao.Deleteproductdao;
import com.insert.bean.Userbean;
import com.insert.dao.Deletedao;

/**
 * Servlet implementation class DeleteProductcontroller
 */
@WebServlet("/DeleteProductcontroller")
public class DeleteProductcontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteProductcontroller() {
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
		doGet(request, response);
		
		String Product = request.getParameter("Product");
		
		Productbean p = new Productbean();
		p.setProduct(Product);
		
		Deleteproductdao d = new Deleteproductdao();
		boolean status;
		try {
			status= d.Deleteproduct(p);
			 if (status) {
//				 RequestDispatcher rd = request.getRequestDispatcher("cart.jsp");
//		            response.sendRedirect("cart.jsp");  // Redirect if deletion is successful
				 
				 response.sendRedirect("Productlisttable.jsp");
		        } else {
		            RequestDispatcher rd = request.getRequestDispatcher("Error.jsp");
		            rd.forward(request, response);  // Forward if deletion fails
		        }
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
