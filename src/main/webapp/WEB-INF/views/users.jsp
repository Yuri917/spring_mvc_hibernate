<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>User Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #4CAF50;
            color: white;
        }

        .btn {
            padding: 8px 12px;
            text-decoration: none;
            color: white;
            border-radius: 4px;
            display: inline-block;
            margin: 2px;
        }

        .add-btn {
            background-color: #4CAF50;
            margin-bottom: 20px;
        }

        .edit-btn {
            background-color: #008CBA;
        }

        .delete-btn {
            background-color: #f44343;
        }
    </style>
</head>
<body>
<h1>User Management System</h1>

<a href="${pageContext.request.contextPath}/users/add-form" class="btn add-btn">Add New User</a>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Age</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="user" items="${users}">
        <tr>
            <td>${user.id}</td>
            <td>${user.name}</td>
            <td>${user.email}</td>
            <td>${user.age}</td>
            <td>
                <a href="${pageContext.request.contextPath}/users/edit/${user.id}" class="btn edit-btn">Edit</a>
                <a href="${pageContext.request.contextPath}/users/delete/${user.id}"
                   class="btn delete-btn"
                   onclick="return confirm('Are you sure you want to delete this user?')">Delete</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>