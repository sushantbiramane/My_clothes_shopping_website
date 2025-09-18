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
<a href="#"> <img src="photos/logo.png" class="logo"> </a>  <div>
	<ul id="navbar">
	<li> <a href="index.jsp">Home</a></li>
	<li> <a  href="shop.jsp">Shop</a></li>
	<li> <a  href="blog.jsp">Blog</a></li>
	<li> <a class="active" href="about.jsp">About</a></li>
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
 <section id ="page-header" class="about-header">

 <h2>#KnowUs</h2>
 
 <p>Loren ipsum dolor sit amet, consectetur</p>
 
  </section>
<section id="about-head" class="section-p1">
<img src="photos/a6.jpg" alt="">
<div>
<h2>Who We Are?</h2>
<p>Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis auteirure
dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.</p>
<abbr title="">Create stunning images with as much or as little control as you like thanks to a choice of Basic and Creative modes.</abbr>
<br><br>
<marquee bgcolor="#ccc" loop="-1" scrollamount="5" width="100%">Create
stunning images with as much or as little control as you like thanks to a choice of Basic and Creative modes.
</marquee>
</div>
</section>
<section id="about-app"  class="section-p1">
<h1>Download Our <a href="#">App</a></h1>
<div class="video">
<video autoplay muted loop src="photos/1 (1).mp4"></video>
</div>
</section>
<section id="feature" class="section-p1">
<div class="fe-box">
<img src="photos/f1.png" alt="">
<h6>Free shipping</h6>
 </div>
 <div class="fe-box">
<img src="photos/f2.png" alt="">
<h6>Online Order</h6>
 </div>
 <div class="fe-box">
<img src="photos/f3.png" alt="">
<h6>Save Money</h6>
 </div>
 <div class="fe-box">
<img src="photos/f4.png" alt="">
<h6>Promotions</h6>
 </div>
 <div class="fe-box">
<img src="photos/f5.png" alt="">
<h6>Happy Sell</h6>
 </div>
  <div class="fe-box">
<img src="photos/f6.png"alt="">
<h6>F24/7 Support</h6>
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
        <script src=""></script>
    </body>

</html>