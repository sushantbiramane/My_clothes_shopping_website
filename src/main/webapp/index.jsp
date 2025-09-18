<%@page import="com.Project.Dao.Productdao"%>
<%@page import="com.Project.Bean.Productbean"%>
<%@page import="java.util.ArrayList"%>
<% 
Productdao pd=new Productdao();
ArrayList<Productbean> list = pd.show();
%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
</body>
</html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
  <link rel="stylesheet" href="css/style.css">
  <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
 
  <script src=""></script>
</head>
<body>
  <jsp:include page="header.jsp"></jsp:include>
 <section id ="hero" >
 <h4>Trade-in-offer</h4>
 <h2>Super value deals</h2>
 <h1>On all products</h1>
 <p>Save more with coupons & up to 70% off!</p>
<a href="Ecommerce_Registration.jsp"><button>Shop Now</button></a>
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
<section id="product1" class="section-p1">
<h2>Featured products</h2>
<p>Summer Collection New Modern Design</p>

</section>
	<section id="banner" class="section-m1">
	<h4>Repair Services</h4>
	<h2>Up to <span> 70% Off</span> - All T-Shirts & Accessories</h2>
	<button class="normal">Explore More</button>
	</section>
<section id="product1" class="section-p1">
<h2>New Arrivals</h2>
<p>Summer Collection New Modern Design</p>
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
</div>
</section>
<section id="sm-banner" class="section-p1">
<div class="banner-box">
<h4>crazy deals</h4>
<h2>buy 1 get 1 free</h2>
<span>The best classic dress is on sale at Trendy Threads</span>
<button class="white">Learn More</button>
</div>
<div class="banner-box banner-box2">
<h4>spring/summer</h4>
<h2>upcomming season</h2>
<span>The best classic dress is on sale at Trendy Threads</span>
<button class="white">Collection</button>
</div>
</section>
<section id="banner3">
<div class="banner-box ">
<h2>SEASON SALE</h2>
<h3>Winter Collection -50% OFF</h3>
</div>
<div class="banner-box banner-box2">
<h2>NEW FOOTWEAR COLLECTION </h2>
<h3>spring/summer 2022</h3>
</div>
<div class="banner-box banner-box3">
<h2>T-SHIRTS</h2>
<h3>New Trendy Prints</h3>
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
</body>
</html>
	