<%@page import="com.Project.Dao.Checkoutdao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.Project.Bean.Checkoutbean"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
 <link rel="stylesheet" href="css/order.css">
</head>
<body>
<!-- Container for the table -->
<div class="table-container">

  <!-- Start of the table -->
  <table>

    <!-- Table header row -->
    <thead>
      <tr>
        <th>Full Name</th>
        <th>Address</th>
        <th>Email</th>
        <th>City</th>
        <th>Pin Code</th>
        <th>Phone Number</th>
        <th>Payment Option</th>
      </tr>
    </thead>

    <!-- Table body with data rows -->
    <tbody>

      <!-- First data row -->
       <% Checkoutdao d2=new Checkoutdao();
       ArrayList<Checkoutbean> list = (ArrayList<Checkoutbean>) session.getAttribute("orderlist");
       for (Checkoutbean s : list) { %>
      <tr>
        <td data-label="Full Name"><%= s.getFull_Name() %></td>
        <td data-label="Address"><%= s.getAddress() %></td>
         <td data-label="Email"><%= s.getEmail() %></td>
        <td data-label="City"><%= s.getCity() %></td>
        <td data-label="Pin Code"><%= s.getPin_Code() %></td>
        <td data-label="Phone Number"><%= s.getPhone_Number() %></td>
        <td data-label="Payment Option"> <%= s.getPayment_Option() %></td>
      </tr>

     <% } %>
    </tbody>
    
  </table>
  <!-- End of table -->

</div>
<!-- End of container -->
</body>
</html>