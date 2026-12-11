package com.clinicmanagement.controller;

import com.clinicmanagement.util.DatabaseConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            adminLogin(request, response);
        } else if ("addDoctor".equals(action)) {
            addDoctor(request, response);
        }
    }

    private void adminLogin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try (Connection conn = DatabaseConnection.initializeDatabase();
             PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM Admin WHERE username = ? AND password = ?")) {
             
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                response.sendRedirect("admin/addDoctor.jsp");
            } else {
                response.sendRedirect("admin/adminLogin.jsp?status=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/adminLogin.jsp?status=error");
        }
    }

    private void addDoctor(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String name = request.getParameter("name");
        String specialization = request.getParameter("specialization");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        try (Connection conn = DatabaseConnection.initializeDatabase();
             PreparedStatement pstmt = conn.prepareStatement("INSERT INTO Doctor (name, specialization, email, phone) VALUES (?, ?, ?, ?)")) {

            pstmt.setString(1, name);
            pstmt.setString(2, specialization);
            pstmt.setString(3, email);
            pstmt.setString(4, phone);
            int row = pstmt.executeUpdate();

            if (row > 0) {
                response.sendRedirect("admin/addDoctor.jsp?status=success");
            } else {
                response.sendRedirect("admin/addDoctor.jsp?status=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/addDoctor.jsp?status=error");
        }
    }
}
