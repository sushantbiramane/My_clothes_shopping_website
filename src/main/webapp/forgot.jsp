<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Forgot Password - E-Commerce</title>
  <link rel="stylesheet" href="css/Ecommerce.css" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

  <form class="registration-form" action="Forgotpasswordcontroller" method="POST">
    <h2><i class="fas fa-unlock-alt"></i> Forgot Password</h2>

    <div class="form-group">
      <label for="forgotEmail">Enter your registered Email Address</label>
      <input type="email" id="forgotEmail" name="Email" required />
    </div>

    <p class="error-message" id="forgotError"></p>

    <button type="submit" class="submit-btn">FORGET PASSWORD</button>

    <div style="margin-top: 10px; text-align: center;">
      <a href="Ecommerce_Login.jsp" style="color: red; text-decoration: none;">Back to Login</a>
    </div>
  </form>

  <script src="eco_reg.js"></script>
</body>
</html>

</body>
</html>