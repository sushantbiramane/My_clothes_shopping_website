<%@page import="com.Project.Bean.Productbean"%>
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
 <section id="prodetails" class="section-p1">
 <div class="single-pro-image">
 <%Productbean p=(Productbean)session.getAttribute("Product"); %>
 <img src="photos/<%=p.getProduct() %>" width="100%" id="MainImg" alt="">


 </div>
 <div class="single-pro-details">
 <h6>Home / T-Shirts</h6>
 <form action="Cartcontroller" method="get">
 <h4><%=p.getProduct_Name() %></h4>
  <input type="hidden" name="Product_img" value="<%=p.getProduct() %>">
 <input type="hidden" name="Product_name" value="<%=p.getProduct_Name() %>">
 <h2>Rs.<%=p.getPrize() %></h2>
 <input type="hidden" name="Price" value="<%=p.getPrize() %>">
 <select name="Size" >
 <option>Select Size</option>
 <option value="XL">XL</option>
 <option value="XXL">XXL</option>
 <option value="Small">Small</option>
 <option value="Large">Large</option>

 </select>
 <input name="Quantity" type="number" value="1"></input>
 <%String Email=(String)session.getAttribute("Email");
  if(Email!=null){%>
  <input type="hidden" name="User" value="<%=Email %>">
  <button class="normal" type="submit">Add To Cart</button>
 
  <%
  }else{%>
  <a href="Ecommerce_Login.jsp" class="normal">Add To Cart</a>
  
  <% 
	  
  }
 %>
 
 
 </form>
 <h4>Product details</h4>
 <span>The Gildan Ultra Cotton T-shirt is made from a substantial 6.0 oz. per sq. yd. fabric constructed from 100% cotton, this classic fit preshrunk jersey knit provides unmatched comfort with each wear. Featuring a taped neck and shoulder, and a seamless double-needle collar, and available in a range of colors, it offers it all in the ultimate head-turning package.</span>
 </div>
 </section>
 <section id="product1" class="section-p1">
<h2>Featured Products</h2>
<p>Summer Collection New Modern Design</p>
<div class="pro-container">
	<div class="pro">
	<img src="photos/n1.jpg" alt="">
	<div class="des">
	<span>adidas</span>
	<h5>Cyber Samurai T-Shirt</h5>
	<div class="star">
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	</div>
	<h4>$78</h4>
	</div>
	<a href="#"><i class="fas fa-shopping-cart cart"></i></a>

	</div>
	<div class="pro">
	<img src="photos/n2.jpg" alt="">
	<div class="des">
	<span>adidas</span>
	<h5>Time Traveler T-Shirt</h5>
	<div class="star">
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	</div>
	<h4>$78</h4>
	</div>
	<a href="#"><i class="fas fa-shopping-cart cart"></i></a>

	</div>
	<div class="pro">
	<img src="photos/n3.jpg" alt="">
	<div class="des">
	<span>adidas</span>
	<h5>Astral Plane Explorer T-Shirt</h5>
	<div class="star">
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	</div>
	<h4>$78</h4>
	</div>
	<a href="#"><i class="fas fa-shopping-cart cart"></i></a>

	</div>
	<div class="pro">
	<img src="photos/n4.jpg" alt="">
	<div class="des">
	<span>adidas</span>
	<h5>Tribal Tiger T-Shirt</h5>
	<div class="star">
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	<i class="fas fa-star"> </i>
	</div>
	<h4>$78</h4>
	</div>
	<a href="#"><i class="fas fa-shopping-cart cart"></i></a>

	</div>
	

	
	
	
</div>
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
<img class="logo" src="D:\New folder\download.png" alt="";>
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
       <script>
	 var MainImg = document.getElementById("MainImg");
var smallimg = document.getElementsByClassName("small-img");

smallimg[0].onclick = function() {
    MainImg.src = smallimg[0].src;
}
smallimg[1].onclick = function() {
    MainImg.src = smallimg[1].src;
}
smallimg[2].onclick = function() {
    MainImg.src = smallimg[2].src;
}
smallimg[3].onclick = function() {
    MainImg.src = smallimg[3].src;
}

	   </script>
	   <script src="script.js"></script>
    </body>

</html>