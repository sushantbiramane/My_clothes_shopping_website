<%@page import="com.Project.Dao.Productdao"%>
<%@page import="com.Project.Bean.Productbean"%>
<%@page import="java.util.ArrayList"%>
<% 
Productdao pd=new Productdao();
ArrayList<Productbean> list = pd.show();


%>
       
     
          
      

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tech2etc Ecommerce Tutorial</title>
        <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />

        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
 <section id ="header" >
  
  <a href="#"> <img src="photos/logo.png" class="logo"> </a>
  <div>
	<ul id="navbar">
	<li> <a href="index.jsp">Home</a></li>
	<li> <a class="active" href="shop.jsp">Shop</a></li>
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
	
	<li> <a href="cart.jsp"><i class="fa fa-shopping-bag" aria-hidden="true"></i></a></li>
	</ul>
  
   </div>
  </section>
 <section id ="page-header" >

 <h2>#stayhome</h2>
 
 <p>Save more with coupons & up to 70% off!</p>
 
  </section>

<section id="product1" class="section-p1">

<div class="pro-container">

   <% for (Productbean s : list) {  %>
	<div class="pro" onclick="window.location.href='Singleproductcontroller?Product_Name=<%=s.getProduct_Name()%> ';">
	<img src="photos/<%=s.getProduct() %>" alt="">
	<div class="des">
	<span>adidas</span>
	<h5><%=s.getProduct_Name() %></h5>
	<div class="star">
	<%
	int rate=Integer.parseInt(s.getRating());
	for(int i=1;i<=5;i++){ 
	if(i<=rate){
	%>
	<i class="fas fa-solid fa-star"> </i>
	<%}else{ %>
	<i class="fas fa-light fa-star " style="color:black"></i>
	<%}} %>
	</div>
	<h4>$<%=s.getPrize() %></h4>
	</div>
	<a href="Singleproductcontroller?Product_Name=<%=s.getProduct_Name()%>"><i class="fas fa-shopping-cart cart"></i></a>

	</div>
	<%} %>
	 
	
</div>
</section>
<section id="pagination" class="section-p2">
<a href="#">1</a>
<a href="#">2</a>
<a href="#"><i class="fal fa-long-arrow-alt-right"></i></a>

</section>
<section id="newsletter" class="section-p1 section-m1">
<div class="newstext">
<h4> Sign Up For Newsletter</h4>
<P>Get Email updates about our latest shop and <span>special offers.</span></P>
</div>
<div class="form">
<input type="text" placeholder="your email address">
<button class="normal">Sign Up</button>
</div>
</section>
<footer class="section-p1">
<div class="col">
<img class="logo" src="photos/logo.png" alt="";>
<h4>Contact</h4>
<p><strong>Address: </strong>562 Wellington Road, Street 32, Satara</p>
<p><strong>Phone: </strong>+91 7249681911</p>
<p><strong>Hours: </strong>10:00 - 18:00, Mon-Sat</p>
<div class="follow">
<h4> Follow Us </h4>
</div>
<div class="icon">
<i class="fab fa-facebook-f"></i>
<i class="fab fa-twitter"></i>
<i class="fab fa-instagram"></i>
<i class="fab fa-pinterest-p"></i>
<i class="fab fa-youtube"></i>

</div>
</div>
<div class="col">
<h4>About</h4>
<a href="about.jsp">About us</a>
<a href="#">Delivery Information</a>
<a href="#">Privacy Policy</a>
<a href="#">Term & Conditions</a>
<a href="Contact.jsp">Contact us</a>
</div>
<div class="col">
<h4>My Account</h4>
<a href="Ecommerce_Login.jsp">Sign in</a>
<a href="cart.jsp">View Cart</a>
<a href="#">My Wishlist</a>
<a href="#">Track My Order</a>
<a href="#">Help</a>
</div>
<div class="col install">
<h4>Install App</h4>
<p>From App Store or Google Play</p>
<div class="row">
<img src="photos/app.jpg" alt="">
<img src="photos/play.jpg" alt="">
</div>
<p>Secured Payment Gateways</p>
<img src="photos/pay.png" alt="">

</div>
<div class="copyright">

</div>
</footer>
        <script src=""></script>
    </body>

</html>