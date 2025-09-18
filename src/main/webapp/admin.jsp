<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="css/admin.css"> <!-- Link to your CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

    <div class="admin-container">
        <aside class="sidebar">
            <h2>Admin Panel</h2>
            <ul>
                <!-- Links to other pages (with the same color) -->
                <li><a href="Productcontroller"><i class="fas fa-box"></i> Products</a></li>
                <li><a href="order.jsp"><i class="fas fa-shopping-cart"></i> Orders</a></li>
                <li><a href="Customershowcontroller"><i class="fas fa-users"></i> Customers</a></li>
                <li><a href="Categories.jsp"><i class="fas fa-tags"></i> Categories</a></li>
                <li><a href="index.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </aside>
        <main class="main-content">
            <header>
                <h1>Welcome, Admin</h1>
            </header>
            <section class="dashboard">
                <div class="card">
                    <h3>Total Products</h3>
                    <p>56</p>
                </div>
                <div class="card">
                    <h3>Total Orders</h3>
                    <p>30</p>
                </div>
                <div class="card">
                    <h3>Total Customers</h3>
                    <p>100</p>
                </div>
            </section>
        </main>
    </div>
</body>
</html>
