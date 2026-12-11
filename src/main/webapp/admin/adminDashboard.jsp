<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <header>
        <h1>Admin Dashboard - Clinic Management System</h1>
    </header>
    
    <nav>
        <ul>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/addDoctor.jsp">Add Doctor</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/viewPatients.jsp">View Patients</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/manageBooking.jsp">Manage Bookings</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/logout.jsp">Logout</a></li>
        </ul>
    </nav>
    
    <div class="container">
        <div class="admin-dashboard">
            <!-- Sidebar for navigation -->
            <div class="sidebar">
                <h3>Admin Menu</h3>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/admin/addDoctor.jsp">Add Doctor</a></li>
                    <li><a href="${pageContext.request.contextPath}/admin/viewPatients.jsp">View Patients</a></li>
                    <li><a href="${pageContext.request.contextPath}/admin/manageBooking.jsp">Manage Bookings</a></li>
                    <li><a href="${pageContext.request.contextPath}/admin/logout.jsp">Logout</a></li>
                </ul>
            </div>
            
            <!-- Main Content Area -->
            <div class="content">
                <h2>Welcome, Admin!</h2>
                <p>Here you can manage the Clinic System.</p>

                <!-- Sample admin tasks -->
                <section>
                    <h3>Tasks Overview</h3>
                    <table>
                        <tr>
                            <th>Action</th>
                            <th>Description</th>
                        </tr>
                        <tr>
                            <td><a href="${pageContext.request.contextPath}/admin/addDoctor.jsp">Add Doctor</a></td>
                            <td>Register new doctors in the system.</td>
                        </tr>
                        <tr>
                            <td><a href="${pageContext.request.contextPath}/admin/viewPatients.jsp">View Patients</a></td>
                            <td>View all patient records.</td>
                        </tr>
                        <tr>
                            <td><a href="${pageContext.request.contextPath}/admin/manageBooking.jsp">Manage Bookings</a></td>
                            <td>Approve or cancel patient appointments.</td>
                        </tr>
                    </table>
                </section>
            </div>
        </div>
    </div>

    <footer>
        <p>Clinic Management System &copy; 2024</p>
    </footer>
</body>
</html>
