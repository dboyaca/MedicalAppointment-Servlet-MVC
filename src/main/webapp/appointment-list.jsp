<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.MedicalAppointment" %>
<html>
<head>
    <title>Medical Appointments Management</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { text-align: left; padding: 8px; border-bottom: 1px solid #ddd; }
        th { background-color: #f2f2f2; }
        .btn { padding: 5px 10px; text-decoration: none; background-color: #4CAF50; color: white; border-radius: 3px; }
        .btn-danger { background-color: #f44336; }
        .btn-edit { background-color: #008CBA; }
    </style>
</head>
<body>
    <div style="text-align: center;">
        <h2>Medical Appointments</h2>
        <p>
            <a href="<%=request.getContextPath()%>/new?action=new" class="btn">Add New Appointment</a>
        </p>
    </div>
    
    <div align="center">
        <table border="1">
            <tr>
                <th>ID</th>
                <th>Patient</th>
                <th>Specialty</th>
                <th>State</th>
                <th>Actions</th>
            </tr>
            <%
                List<MedicalAppointment> listAppointments = (List<MedicalAppointment>) request.getAttribute("listAppointments");
                if (listAppointments != null) {
                    for (MedicalAppointment appointment : listAppointments) {
            %>
            <tr>
                <td><%= appointment.getIdMedApp() %></td>
                <td><%= appointment.toArray()[1] %></td>
                <td><%= appointment.toArray()[3] %></td>
                <td><%= appointment.getState() %></td>
                <td>
                    <a href="edit?action=edit&id=<%= appointment.getIdMedApp() %>" class="btn btn-edit">Edit</a>
                    &nbsp;&nbsp;&nbsp;&nbsp;
                    <a href="delete?action=delete&id=<%= appointment.getIdMedApp() %>" class="btn btn-danger">Delete</a>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </table>
    </div>
</body>
</html>