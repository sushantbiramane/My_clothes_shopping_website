


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Insert Product</title>
  <link rel="stylesheet" href="css/producttable.css">
  <link rel="icon" href="https://www.google.com/favicon.ico" type="image/x-icon">
</head>
<body>

  <div class="form-container">
    <h2>Insert New Product</h2>
    <form action="Productcontroller" method="get" >

      <div class="form-group">
        <label for="productImage">Product Image</label>
        <input type="file" id="productImage" name="Product"required>
      </div>

      <div class="form-group">
        <label for="productName">Product Name</label>
        <input type="text" id="productName" name="Product_Name" required>
      </div>

      <div class="form-group">
  <label for="rating" name="Rating">Rating (1 to 5)</label>
  <select id="rating" name="Rating" required>
    <option value="">Select Rating</option>
    <option value="5">5</option>
    <option value="4">4</option>
    <option value="3">3</option>
    <option value="2">2</option>
    <option value="1">1</option>
  </select>
</div>
      

      <div class="form-group">
        <label for="price">Price ($)</label>
        <input type="number" id="price" name="Prize"  required>
      </div>

      <button type="submit">Add Product</button>
    </form>
  </div>

</body>
</html>
