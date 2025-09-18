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

import com.Project.Bean.Checkoutbean;
import com.Project.Bean.Contactbean;
import com.Project.Dao.Checkoutdao;
import com.Project.Dao.Contactdao;

/**
 * Servlet implementation class Checkoutcontroller
 */
@WebServlet("/Checkoutcontroller")
public class Checkoutcontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Checkoutcontroller() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String Full_Name =request.getParameter("Full_Name");
		String Address =request.getParameter("Address");
		String Email = request.getParameter("Email");
		String City =request.getParameter("City");
		String Pin_Code =request.getParameter("Pin_Code");
		String Phone_Number =request.getParameter("Phone_Number");
		String Image_Name =request.getParameter("Image_Name");
		String Total =request.getParameter("Total");
		String Payment_Option =request.getParameter("Payment_Option");
		
		Checkoutbean c = new Checkoutbean();
		c.setFull_Name(Full_Name);
		c.setAddress(Address);
		c.setEmail(Email);
		c.setCity(City);
		c.setPin_Code(Pin_Code);
		c.setPhone_Number(Phone_Number);
		c.setImage_Name(Image_Name);
		c.setTotal(Total);
		c.setPayment_Option(Payment_Option);
		
		Checkoutdao d = new Checkoutdao();
		try {
			boolean status = d.insert(c);
			if(status==true) {
				Checkoutdao d2= new Checkoutdao();
				ArrayList<Checkoutbean> arr = d2.show(c);
				
				HttpSession session = request.getSession();
				session.setAttribute("orderlist", arr);
				RequestDispatcher rd= request.getRequestDispatcher("order.jsp");
				rd.forward(request, response);
			}
			else {
				RequestDispatcher rd= request.getRequestDispatcher("Error.jsp");
				rd.forward(request, response);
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
