<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>User Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }

        .form-container {
            width: 50%;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        .form-group {
            margin: 15px 0;
        }

        label {
            display: inline-block;
            width: 100px;
            font-weight: bold;
        }

        input[type=text], input[type=number], input[type=email] {
            padding: 8px;
            width: 250px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }

        .submit-btn {
            background-color: #4CAF50;
            color: white;
        }

        .cancel-btn {
            background-color: #555;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            margin-left: 10px;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>${empty user.id ? 'Add New User' : 'Edit User'}</h2>

    <form:form modelAttribute="user"
               action="${pageContext.request.contextPath}/users/${empty user.id ? 'add' : 'update'}"
               method="post">

        <form:hidden path="id"/>

        <div class="form-group">
            <label>Name:</label>
            <form:input path="name" required="true"/>
        </div>

        <div class="form-group">
            <label>Email:</label>
            <form:input path="email" type="email" required="true"/>
        </div>

        <div class="form-group">
            <label>Age:</label>
            <form:input path="age" type="number" required="true"/>
        </div>

        <div class="form-group">
            <input type="submit" value="${empty user.id ? 'Add User' : 'Update User'}" class="btn submit-btn"/>
            <a href="${pageContext.request.contextPath}/users" class="btn cancel-btn">Cancel</a>
        </div>
    </form:form>
</div>
</body>
</html>