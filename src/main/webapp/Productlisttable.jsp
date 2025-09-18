<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="com.Project.Bean.Productbean"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stylish Table with Animation</title>
    <link rel="stylesheet" href="css/Table.css">
</head>
<body>

    <div class="container">
         <div class="table-container">
    <h2>Product List</h2>
    <div style="text-align: right; margin-bottom: 10px;">
    <form action="Productlist.jsp" method="get">
        <button type="submit" style="padding: 10px 20px; font-size: 16px;">Add Product</button>
    </form>
</div>
    
   <table>
  <thead>
    <tr>
   
      <th>Product</th>
      <th>Product Name</th>
      <th>Rating</th>
      <th>Price $</th>
       <th>Action</th>
    </tr>
  </thead>
  <tbody>
    <% 
    ArrayList<Productbean> list = (ArrayList<Productbean>) session.getAttribute("userlist");
    for (Productbean s : list) { %>
      <tr>
       
        <td><img style="width: 100px;" src="photos/<%= s.getProduct() %>" alt=""></td>
        <td><%= s.getProduct_Name() %></td>
        <td><%= s.getRating() %></td>
        <td><%= s.getPrize() %></td>
         <td>
          <form action="DeleteProductcontroller" method="POST" >
            <input type="hidden" name="Product" value="<%= s.getProduct() %>">
            <button type="submit" class="delete-btn">Delete</button>
          </form>
        </td>
      </tr>
    <% } %>
  </tbody>
</table>

    </div>

    
    

</body>
</html>
    