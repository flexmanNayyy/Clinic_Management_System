<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.clinicmanagement.util.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Patients</title>
</head>
<body>
    <h2>Patient Records for Doctor</h2>
    <table border="1">
        <tr>
            <th>Patient ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
        </tr>
        <%
            try {
                Connection conn = DatabaseConnection.initializeDatabase();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM Patient");

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getInt("patient_id") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("phone") %></td>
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
