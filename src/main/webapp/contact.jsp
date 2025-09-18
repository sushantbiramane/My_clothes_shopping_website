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
	<li> <a href="about.jsp">About</a></li>
	<li> <a class="active" href="contact.jsp">Contact</a></li>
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

 <h2>#Let's_talk</h2>
 
 <p>LEAVE A MESSAGE, We love to hear from you!</p>
 
  </section>
<section id="contact-details" class="section-p1">
<div class="details">
<span>GET IN TOUCH</span>
<h2>Visit one of our agency locations or contact us today</h2>
<h3>Head Office</h3>
<div>
<li>
<i class="fal fa-map"></i>
<p>56 Glassford Street Glasgow G1 1UL SATARA</p>
</li>
<li>
<i class="far fa-envelope"></i>
<p>contact@example.com </p>
</li>
<li>
<i class="fas fa-phone-alt"></i>
<p>contact@example.com </p>
</li>
<li>
<i class="far fa-clock"></i>
<p>Monday to Saturday: 9.00am to 16.pm </p>
</li>
</div>
</div>
<div class="map">
<iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d60823.732822324426!2d73.97706128648362!3d17.6746147467061!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bc239be08d96bbd%3A0x5f4adf559fb4b19a!2sSatara%2C%20Maharashtra!5e0!3m2!1sen!2sin!4v1743749284695!5m2!1sen!2sin" width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
</div>
</section>

<section id="form-details">
<form action= "Contactcontroller" method="get">
<span>LEAVE A MESSAGE</span>
<h2>We love to hear from you</h2>
<input type="text" placeholder="Your Name" name="Your_Name">
<input type="text" placeholder="E-mail" name="Email">
<input type="text" placeholder="Subject" name="Subject">
<input type = "text "name="Message" id="" cols="30" rows="10" placeholder="Your Message" >
<button class="normal" type="submit">Submit</button>
</form>
<div class="people">
<div>
<img src="photos/ayush.jpg" alt="">
<p><span>Ayush Mohite</span> Senior Marketing Manager <br> Phone: 7249681911
<br>Email: ayushmohite@gmail.com</p>
</div>
<div>
<img src="photos/pappu.jpg" alt="">
<p><span>Pratik Dalvi</span> Senior Marketing Manager <br> Phone: 8806098541
 <br>Email: pratikdalvi@gmail.com</p>
</div>
<div>
<img src="photos/sushant.jpg" alt="">
<p><span>Sushant Biramane</span> Senior Marketing Manager <br> Phone: 9405110549
 <br>Email: sushantbiramane@gmail.com</p>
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