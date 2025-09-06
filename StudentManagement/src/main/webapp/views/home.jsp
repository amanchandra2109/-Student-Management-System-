<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Student Management System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 10px;
            text-align: center;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        input[type="text"] {
            padding: 8px;
            width: 100%;
            margin-bottom: 10px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            cursor: pointer;
            width: 100%;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Student Management</h2>

    <form action="addStudent" method="post">

     <label for="rollno">Roll Number:</label>
            <input type="text" id="rollno" name="rollno" required>

        <label for="name">Student Name:</label>
        <input type="text" id="name" name="name" required>



        <label for="age">Age:</label>
        <input type="text" id="age" name="age" required>

         <label for="adress">Address:</label>
                <input type="text" id="address" name="address" required>

        <input type="submit" value="Add Student">
    </form>

    <h3>Student List</h3>
    <table>
        <thead>
            <tr>
                <th>Roll Number</th>
                <th>Name</th>
                <th>Age</th>
                 <th>Address</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="student" items="${students}">
                <tr>
                    <td>${student.rollno}</td>
                    <td>${student.name}</td>
                    <td>${student.age}</td>
                      <td>${student.address}</td>
                      <td>
                 <a href="deleteStudent?rollno=${student.rollno}" style="color: red; text-decoration: none;">Delete</a>
             </td>

             <td>

              <a href="updateStudent?rollno=${student.rollno}" style="color: red; text-decoration: none;">Update</a>
</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
