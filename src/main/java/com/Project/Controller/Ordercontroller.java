package com.Project.Controller;

import java.io.BufferedReader;
import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.json.JSONObject;

import com.Project.Bean.Orderbean;
import com.Project.Dao.Orderdao;
import com.razorpay.RazorpayClient;

/**
 * Servlet implementation class Ordercontroller
 */
@MultipartConfig
@WebServlet("/Ordercontroller")
public class Ordercontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
	

    /**
     * @see HttpServlet#HttpServlet()
     */
    public Ordercontroller() {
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
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    // Read JSON from request body
		System.out.println("order");
	    StringBuilder sb = new StringBuilder();
	    BufferedReader reader = request.getReader();
	    String line;
	    while ((line = reader.readLine()) != null) {
	        sb.append(line);
	    }
	    String jsonString = sb.toString();

	    // Parse JSON using org.json or any library (like Gson)
	    try {
	        JSONObject jsonObject = new JSONObject(jsonString); // Using org.json
	        String name = jsonObject.getString("name");
	        String phone = jsonObject.getString("phone");
	        String amount = jsonObject.getString("amount");
            String email=jsonObject.getString("email");
	        System.out.println("Name: " + name);
	        System.out.println("Phone: " + phone);
	        System.out.println("Amount: " + amount);
	      
          
	        // Create response JSON
	        JSONObject responseJson = new JSONObject();
	        responseJson.put("status", "created");
	        responseJson.put("amount", Integer.parseInt(amount) * 100); // For Razorpay (in paisa)
	        responseJson.put("id", "order_xyz123"); // Replace with actual order id logic
            
	        Orderbean o=new Orderbean();
	        o.setUser(name);
	        o.setPrice(amount);
	        o.setPhone(phone);
	        Orderdao od=new Orderdao();
	        boolean s=od.show(o);
	        
	        od.delete(email);
	        
			RequestDispatcher rd= request.getRequestDispatcher("Payment.jsp");
			rd.forward(request, response);
	        
	        response.setContentType("application/json");
	        response.getWriter().write(responseJson.toString());
	        
	        

	    } catch (Exception e) {
	        e.printStackTrace();
	        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
	        response.getWriter().write("{\"status\":\"error\"}");
	    }
	}

}
