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

  <form class="registration-form" action="Resetpasswordcontroller" method="POST">
    <h2><i class="fas fa-unlock-alt"></i> Update Password</h2>

    <div class="form-group">
      <label for="forgotEmail">Enter New Password</label>
      <input type="text" id="forgotEmail" name="Password" required />
    </div>
    <div class="form-group">
      <label for="forgotEmail">Confirm Password</label>
      <input type="text" id="forgotEmail" name="Confirm_password" required />
    </div>

    <p class="error-message" id="forgotError"></p>

    <button type="submit" class="submit-btn">CHANGE PASSWORD</button>

    
  </form>

  <script src="eco_reg.js"></script>
</body>
</html>

</body>
</html>