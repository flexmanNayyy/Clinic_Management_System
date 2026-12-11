<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
</head>
<body>
    <h2>Book Appointment</h2>
    <form action="PatientServlet" method="post">
        <input type="hidden" name="action" value="bookAppointment">
        <label for="doctorId">Doctor:</label>
        <select id="doctorId" name="doctorId">
            <!-- Options populated with doctors from the database -->
        </select><br><br>
        <label for="appointmentDate">Appointment Date:</label>
        <input type="date" id="appointmentDate" name="appointmentDate"><br><br>
        <input type="hidden" name="patientId" value="${sessionScope.patientId}">
        <input type="submit" value="Book Appointment">
    </form>
    <c:if test="${param.status == 'success'}">
        <p style="color:green;">Appointment booked successfully.</p>
    </c:if>
    <c:if test="${param.status == 'error'}">
        <p style="color:red;">Error booking appointment. Please try again.</p>
    </c:if>
</body>
</html>
