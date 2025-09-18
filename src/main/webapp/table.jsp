<%@page import="com.Project.Bean.UserbeanP"%>

<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stylish Table with Animation</title>
    <link rel="stylesheet" href="css/Table.css">
</head>
<body>

    <div class="container">
        <h2>User Details</h2>
        <table>
            <thead>
                <tr>
                    <th>First name</th>
                    <th>Last name</th>
                    <th>Mobile number</th>
                    <th>Email</th>
                    <th>Password</th>
                    <th>Confirm Password</th>
                   
                </tr>
            </thead>
            <tbody>
                <% 
                ArrayList<UserbeanP> list = (ArrayList<UserbeanP>) session.getAttribute("userlist");
                for (UserbeanP s : list) { %>
                    <tr>
                        <td><%= s.getFirst_name() %></td>
                        <td><%= s.getLast_name() %></td>
                        <td><%= s.getMobile_number() %></td>
                        <td><%= s.getEmail() %></td>
                        <td><%= s.getPassword() %></td>
                        <td><%= s.getConfirm_password() %></td>
                                  
                        
                       
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    
    

</body>
</html>
