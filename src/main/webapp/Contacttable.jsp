<%@page import="com.Project.Bean.Contactbean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
 <link rel="stylesheet" href="css/Table.css">
</head>
<body>

    <div class="container">
        <h2>User Details</h2>
        <table>
            <thead>
                <tr>
                    <th>Your Name</th>
                    <th>Email</th>
                    <th>Subject</th>
                    <th>Message</th>
                    
                   
                </tr>
            </thead>
            <tbody>
                <% 
                ArrayList<Contactbean> list = (ArrayList<Contactbean>) session.getAttribute("userlist");
                for (Contactbean s : list) { %>
                    <tr>
                        <td><%= s.getYour_Name() %></td>
                        <td><%= s.getEmail() %> </td>
                        <td><%= s.getSubject() %></td>
                        <td><%= s.getMessage() %></td>
                       
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
