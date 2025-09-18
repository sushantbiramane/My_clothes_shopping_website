<%@page import="com.Project.Dao.Cartdao"%>
<%@page import="com.Project.Dao.Userdao"%>
<%@page import="com.Project.Bean.UserbeanP"%>
<%@page import="com.Project.Bean.Cartbean"%>
<%@page import="com.Project.Bean.Productbean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
 <link rel="stylesheet" href="css/checkout.css">
</head>
<body>

<div class="container">
<% 
   				  Userdao u2 = new Userdao();
   				 ArrayList<UserbeanP> list = u2.show();
               
                for (UserbeanP s : list) {
                if(session.getAttribute("Email")!=null){
				if(session.getAttribute("Email").equals(s.getEmail())){
					 %>

  <form action="Checkoutcontroller" method="get" class="checkout-form">

    <!-- Shipping Section -->
    <div class="left-section">
    
                
      <div class="card">
        <h2>Shipping Details</h2>
	 
                    
               
        <label for="name">Full Name</label>
        <input type="text" id="name" name="Full_Name" value="<%= s.getFirst_name() %>">

        <label for="address">Address</label>
        <input type="text" id="address" name="Address" required>
        
        <label for="Email">Email</label>
        <input type="text" id="address" name="Email" value="<%= s.getEmail() %>">

        <label for="city">City</label>
        <input type="text" id="city" name="City" required>

        <label for="zipcode">Pin Code</label>
        <input type="text" id="zipcode" name="Pin_Code" required>

        <label for="phone">Phone Number</label>
        <input type="tel" id="phone" name="Phone_Number" value="<%= s.getMobile_number() %>">
      </div>
 <% }}} %>
  
      <!-- Payment Section -->
      <div class="card">
        <h2>Payment Method</h2>
        <label for="payment">Select Payment Option</label>
        <select id="payment" name="Payment_Option">
          <option value="cod">Cash on Delivery</option>
          <option value="card">Credit/Debit Card</option>
          <option value="upi">UPI</option>
        </select>
      </div>

      <button type="submit" class="place-order">Place Order</button>
    </div>

    <!-- Summary Section -->
    <div class="right-section">
      <div class="card">
        <h2>Order Summary</h2>
<%
    Cartdao u1 = new Cartdao();
    ArrayList<Cartbean> arr = u1.show();
    int total = 0;
    StringBuilder productNames = new StringBuilder();

    if(session.getAttribute("Email") != null) {
        String sessionEmail = session.getAttribute("Email").toString();

        for(Cartbean c : arr) {
            if(sessionEmail.equals(c.getUser())) {
                int price = Integer.parseInt(c.getPrice());
                int quantity = Integer.parseInt(c.getQuantity());
                int subtotal = price * quantity;
                total += subtotal;

                // Append product name
                productNames.append(c.getProduct_name()).append(", ");
            }
        }

        // Remove last comma and space if needed
        if(productNames.length() > 2) {
            productNames.setLength(productNames.length() - 2);
        }
%>
        <label for="image">Product Names</label>
        <input type="text" id="image" name="Image_Name" value="<%= productNames.toString() %>" readonly>

        <label for="total">Total Amount</label>
        <input type="text" id="total" name="Total" value="Rs.<%= total %>" readonly>
<%
    } // end if session email
%>


  </form>
</div>

</body>
</html>