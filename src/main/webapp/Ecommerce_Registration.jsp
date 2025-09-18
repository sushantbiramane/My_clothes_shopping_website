<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Register - E-Commerce</title>
  <link rel="stylesheet" href="css/Ecommerce.css" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
</head>
<body>
  <form class="registration-form" id="registerForm" action= "Usercontroller" method="get">
    <h2> Create Your Account</h2>

    <div class="form-group">
      <label for="firstname">First Name</label>
      <input type="text" id="firstname" name="First_name" placeholder="First_name" required />
    </div>

    <div class="form-group">
      <label for="lastname">Last Name</label>
      <input type="text" id="lastname" name="Last_name" placeholder="Last_name" required />
    </div>

    <div class="form-group">
      <label for="mobile">Mobile Number</label>
      <input type="tel" id="mobile" name="Mobile_number" pattern="[0-9]{10}" placeholder="Mobile_number" required />
    </div>

    <div class="form-group">
      <label for="email">Email</label>
      <input type="email" id="email" name="Email" placeholder="Email" required />
    </div>

    <div class="form-group">
      <label for="password">Password</label>
      <input type="password" id="password" name="Password" placeholder="password"required />
    </div>

    <div class="form-group">
      <label for="confirmPassword">Confirm Password</label>
      <input type="password" id="confirmPassword" name="Confirm_Password" placeholder="confirmPassword" required />
    </div>

    <p class="error-message" id="errorMessage"></p>

    <a href="Ecommerce_Login.jsp"><button type="submit" class="submit-btn">Register</button></a>
  </form>

  <script src="eco_reg.js"></script>
</body>
</html>
    