<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<section id ="header" >
  <a href="#"> <img src="photos/logo.png" class="logo"> </a>
  <div>
	<ul id="navbar">
	<li> <a class="active" href="index.jsp">Home</a></li>
	<li> <a href="shop.jsp">Shop</a></li>
	<li> <a href="blog.jsp">Blog</a></li>
	<li> <a href="about.jsp">About</a></li>
	<li> <a href="contact.jsp">Contact</a></li>
	<%String name=(String)session.getAttribute("name");
	if(name!=null){%>
	<li> <a href="#">Welcome <%=name %></a></li>
	<li> <a href="Logoutcontroller">Logout</a></li>
	
		
	<% }else{%>
		<li> <a href="Ecommerce_Login.jsp">Login</a></li>
	<%} %>
	
	<li> <a href="Showcartcontroller"><i class="fa fa-shopping-bag" aria-hidden="true"></i></a></li>
	</ul>
  
   </div>
  </section>
</body>
</html>