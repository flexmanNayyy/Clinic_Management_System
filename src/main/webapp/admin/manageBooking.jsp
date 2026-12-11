<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.clinicmanagement.util.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Bookings</title>
</head>
<body>
    <h2>Manage Appointments</h2>
    <table border="1">
        <tr>
            <th>Booking ID</th>
            <th>Patient Name</th>
            <th>Doctor Name</th>
            <th>Appointment Date</th>
        </tr>
        <%
            try {
                Connection conn = DatabaseConnection.initializeDatabase();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(
                    "SELECT b.booking_id, p.name AS patient_name, d.name AS doctor_name, b.appointment_date " +
                    "FROM Booking b " +
                    "JOIN Patient p ON b.patient_id = p.patient_id " +
                    "JOIN Doctor d ON b.doctor_id = d.doctor_id");

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getInt("booking_id") %></td>
                        <td><%= rs.getString("patient_name") %></td>
                        <td><%= rs.getString("doctor_name") %></td>
                        <td><%= rs.getDate("appointment_date") %></td>
                    </tr>
        <%
                }
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>
</body>
</html>
