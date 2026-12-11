<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Doctor</title>
</head>
<body>
    <h2>Add New Doctor</h2>
    <form action="AdminServlet" method="post">
        <input type="hidden" name="action" value="addDoctor">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name"><br><br>
        <label for="specialization">Specialization:</label>
        <input type="text" id="specialization" name="specialization"><br><br>
        <label for="email">Email:</label>
        <input type="email" id="email" name="email"><br><br>
        <label for="phone">Phone:</label>
        <input type="text" id="phone" name="phone"><br><br>
        <input type="submit" value="Add Doctor">
    </form>
    <c:if test="${param.status == 'success'}">
        <p style="color:green;">Doctor added successfully.</p>
    </c:if>
    <c:if test="${param.status == 'error'}">
        <p style="color:red;">Error adding doctor. Please try again.</p>
    </c:if>
</body>
</html>
