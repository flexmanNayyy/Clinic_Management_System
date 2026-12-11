<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Registration</title>
</head>
<body>
    <h2>Register as a Patient</h2>
    <form action="PatientServlet" method="post">
        <input type="hidden" name="action" value="register">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name"><br><br>
        <label for="email">Email:</label>
        <input type="email" id="email" name="email"><br><br>
        <label for="phone">Phone:</label>
        <input type="text" id="phone" name="phone"><br><br>
        <label for="password">Password:</label>
        <input type="password" id="password" name="password"><br><br>
        <input type="submit" value="Register">
    </form>
    <c:if test="${param.status == 'success'}">
        <p style="color:green;">Registration successful.</p>
    </c:if>
    <c:if test="${param.status == 'error'}">
        <p style="color:red;">Error in registration. Please try again.</p>
    </c:if>
</body>
</html>
