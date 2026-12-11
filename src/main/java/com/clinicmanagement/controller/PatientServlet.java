package com.clinicmanagement.controller;

import com.clinicmanagement.util.DatabaseConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class PatientServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("register".equals(action)) {
            registerPatient(request, response);
        } else if ("bookAppointment".equals(action)) {
            bookAppointment(request, response);
        }
    }

    private void registerPatient(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        try (Connection conn = DatabaseConnection.initializeDatabase();
             PreparedStatement pstmt = conn.prepareStatement("INSERT INTO Patient (name, email, phone, password) VALUES (?, ?, ?, ?)")) {

            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, phone);
            pstmt.setString(4, password);
            int row = pstmt.executeUpdate();

            if (row > 0) {
                response.sendRedirect("patient/register.jsp?status=success");
            } else {
                response.sendRedirect("patient/register.jsp?status=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("patient/register.jsp?status=error");
        }
    }

    private void bookAppointment(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        int patientId = Integer.parseInt(request.getParameter("patientId"));
        String appointmentDate = request.getParameter("appointmentDate");

        try (Connection conn = DatabaseConnection.initializeDatabase();
             PreparedStatement pstmt = conn.prepareStatement("INSERT INTO Booking (patient_id, doctor_id, appointment_date) VALUES (?, ?, ?)")) {

            pstmt.setInt(1, patientId);
            pstmt.setInt(2, doctorId);
            pstmt.setDate(3, java.sql.Date.valueOf(appointmentDate));
            int row = pstmt.executeUpdate();

            if (row > 0) {
                response.sendRedirect("patient/bookAppointment.jsp?status=success");
            } else {
                response.sendRedirect("patient/bookAppointment.jsp?status=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("patient/bookAppointment.jsp?status=error");
        }
    }
}
