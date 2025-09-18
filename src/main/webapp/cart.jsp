<%@page import="com.Project.Bean.Cartbean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<
<!DOCTYPE html>
<html lang="en">

    <head>
    <meta charset="ISO-8859-1">
<title>Insert title here</title>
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
	<li> <a  href="shop.jsp">Shop</a></li>
	<li> <a  href="blog.jsp">Blog</a></li>
	<li> <a href="about.jsp">About</a></li>
	<li> <a  href="contact.jsp">Contact</a></li>
	<%String name=(String)session.getAttribute("name");
	if(name!=null){%>
	<li> <a href="#">Welcome <%=name %></a></li>
	<li> <a href="Logoutcontroller">Logout</a></li>
	
		
	<% }else{%>
		<li> <a href="Ecommerce_Login.jsp">Login</a></li>
	<%} %>
	
	<li> <a class="active" href="cart.jsp"><i class="fa fa-shopping-bag" aria-hidden="true"></i></a></li>
	</ul>
  
   </div>
  </section>
 <section id ="page-header" class="about-header">

 <h2>#Cart</h2>
 
 <p>LEAVE A MESSAGE, We love to hear from you!</p>
 
  </section>
<section id="cart" class="section-p1">
<table width="100%">
<thead>
<tr>
<td>Remove</td>
<td>Image</td>
<td>Product</td>
<td>Price</td>
<td>Quantity</td>
<td>Subtotal</td>
</tr>
</thead>
<tbody>
<%ArrayList<Cartbean> arr=(ArrayList)session.getAttribute("userlist");
int total=0;
for(Cartbean c:arr){
	if(session.getAttribute("Email")!=null){
	if(session.getAttribute("Email").equals(c.getUser())){
    int price=Integer.parseInt(c.getPrice());
    int quantity=Integer.parseInt(c.getQuantity());
    int subtotal=price*quantity;
    total=total+subtotal;
%>
<tr>
<td><a href="Cartdeletecontroller?Product_img=<%=c.getProduct_img()%>"><i class="far fa-times-circle"></i></a></td>
<td><img src="photos/<%=c.getProduct_img() %>" alt=""></td>
<td><%=c.getProduct_name() %></td>
<td>Rs.<%=c.getPrice() %></td>
<td><input type="number" value="<%=c.getQuantity()%>"></td>
<td>Rs.<%=subtotal %></td>

</tr>
<%}}} %>

</tbody>
</table>
</section>

<section id="cart-add" class="section-p1">
<div id="coupon">
<h3>Apply Coupon</h3>
<div>
<input type="text" placeholder="Enter Your Coupon">
<button class="normal">Apply</button>
</div>
</div>
<div id="subtotal">
<h3>Cart Totals</h3>
<table>
<tr>
<td>Cart Subtotal</td>
<td>Rs <%=total %></td>
</tr>
<tr>
<td>Shipping</td>
<td>Free</td>
</tr>
<tr>
<td><strong>Total</strong></td>
<td><strong>Rs <%=total %></strong></td>

</tr>

</table>
<%if(session.getAttribute("name")!=null){%>
<input type="hidden" id="name" value="<%=session.getAttribute("name")%>">
<input type="hidden" id="amount" value="<%=total%>">
<input type="hidden" id="phone" value="<%=session.getAttribute("phone")%>">
<input type="hidden" id="email" value="<%=session.getAttribute("Email")%>">

<a href="checkout.jsp" class="normal">Proceed to checkout</a>

<%}else{ %>
<button class="normal">Proceed to checkout</button>
<%} %>
</div>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"
	integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo="
	crossorigin="anonymous"></script>

<script src="https://checkout.razorpay.com/v1/checkout.js"></script>
<script>
  
  const paymentStart=()=>{
	  console.log("HII");
	 
	  let name = document.querySelector("#name").value;
	 
	  let phone = document.querySelector("#phone").value;
	 
	  let amount=document.querySelector("#amount").value;
	  let email=document.querySelector("#email").value;
	  
	 
	  console.log("amount "+amount);
	  
	  console.log(amount);
	  if(amount=='' || amount==null){
		  alert("amount required");
		  return;
	  }
	  
	  // Check if required fields are filled
	  if (!name ||!phone) {
	    alert("Please fill all the required fields.");
	    return;
	  }

	 
	  $.ajax({
		  url:"Ordercontroller",
		  data:JSON.stringify({
			  amount:amount,
			  info:'order_request',
			  name:name,
		     
		  	 email:email,
		      phone:phone,
		     	  
		  }),
		  contentType:'application/json',
		  type:'POST',
		  dataType:'json',
		  success:function(response){
			  console.log("Hello");
			  console.log(response);
			  if(response.status=="created"){
				  var options = {
						  key: "rzp_test_HYCG9XE3B6gozQ", // Enter the Key ID generated from the Dashboard
						  amount: response.amount, // Amount is in currency subunits. Default currency is
						 
						  currency: "INR",
						  name: "Payment Gateway Demo",
						  description: "Test Transaction",
						  image: "https://example.com/your_logo",
						  order_id: response.id,
						 
						  handler: function (response){
						  console.log(response.razorpay_payment_id);
						  console.log(response.razorpay_order_id);
						  console.log(response.razorpay_signature);
						  alert("Payment Successful");
						  },
						  
						  prefill: {
						  name: name,
						 
						  contact: phone
						  },
						 
						  
						 
						  theme: {
						  color: "#3399cc"
						  }
						  };
						 
				          var rzp = new Razorpay(options);
						  
						  rzp.open();
						 
			  
		  }
		  },
		  error:function(error){
			  console.log(error);
		  }
		  
	  })
	  
  }
  
  </script>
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
<a href="#">About us</a>
<a href="#">Delivery Information</a>
<a href="#">Privacy Policy</a>
<a href="#">Term & Conditions</a>
<a href="#">Contact us</a>
</div>
<div class="col">
<h4>My Account</h4>
<a href="#">Sign in</a>
<a href="#">View Cart</a>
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
<p>@ 2021, Tech etc - HTML CSS Ecommerce Template</p>
</div>
</footer>
        <script src=""></script>
    </body>

</html>