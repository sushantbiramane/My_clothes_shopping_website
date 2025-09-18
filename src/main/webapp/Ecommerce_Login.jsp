<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>


<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login - E-Commerce</title>
  <link rel="stylesheet" href="css/Ecommerce.css" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  
</head>
<body>

  <form class="registration-form" id="loginForm" action= "Userlogincontroller" method="get">
    <h2> Login to Your Account</h2>

    <div class="form-group">
      <label for="loginEmail">Email Address</label>
      <input type="email" id="loginEmail" name="Email" required />
    </div>

    <div class="form-group">
      <label for="loginPassword">Password</label>
      <input type="password" id="loginPassword" name="Password" required />
    </div>

    <p class="error-message" id="loginError"></p>

  <a href="index.jsp">  <button type="submit" class="submit-btn">Login</button></a>
 
  
  <div style="margin-top: 10px;">
    <a href="forgot.jsp" style="color: red; text-decoration: none;">Forgot Password? |</a>
    <a href="Ecommerce_Registration.jsp" style="color: red; text-decoration: none;">Create New Account</a>
  </div>
  </form>

  <script src="eco_reg.js"></script>
</body>
</html>
