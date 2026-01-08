<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.MedicalAppointment" %>
<html>
<head>
    <title>Appointment Form</title>
</head>
<body>
    <div align="center">
        <%
            MedicalAppointment appointment = (MedicalAppointment) request.getAttribute("appointment");
            boolean isEdit = (appointment != null);
        %>
        
        <h2>
            <%= isEdit ? "Edit Appointment State" : "Add New Appointment" %>
        </h2>
        
        <form action="<%= request.getContextPath() %>/" method="post">
            
            <input type="hidden" name="action" value="<%= isEdit ? "update" : "insert" %>">
            
            <% if (isEdit) { %>
                <input type="hidden" name="id" value="<%= appointment.getIdMedApp() %>" />
            <% } %>

            <table border="1" cellpadding="5">
                <% if (!isEdit) { %>
                <tr>
                    <th>Patient ID:</th>
                    <td>
                        <input type="number" name="idPet" required value="" />
                    </td>
                </tr>
                <tr>
                    <th>Doctor ID:</th>
                    <td>
                        <input type="number" name="idDoctor" required value="" />
                    </td>
                </tr>
                <tr>
                    <th>Start Time:</th>
                    <td>
                        <input type="datetime-local" name="startTime" required value="" />
                    </td>
                </tr>
                <tr>
                    <th>End Time:</th>
                    <td>
                        <input type="datetime-local" name="endTime" required value="" />
                    </td>
                </tr>
                <% } else { %>
                <tr>
                    <th>Patient:</th>
                    <td>
                        <input type="text" value="<%= appointment.toArray()[1] %>" disabled />
                    </td>
                </tr>
                <% } %>
                
                <tr>
                    <th>State:</th>
                    <td>
                        <select name="state">
                            <option value="Programada" <%= (isEdit && "Programada".equals(appointment.getState())) ? "selected" : "" %>>Programada</option>
                            <option value="Completada" <%= (isEdit && "Completada".equals(appointment.getState())) ? "selected" : "" %>>Completada</option>
                            <option value="Cancelada" <%= (isEdit && "Cancelada".equals(appointment.getState())) ? "selected" : "" %>>Cancelada</option>
                        </select>
                    </td>
                </tr>
                
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" value="Save" />
                    </td>
                </tr>
            </table>
        </form>
        
        <p>
            <a href="<%= request.getContextPath() %>/list">Back to List</a>
        </p>
    </div>
</body>
</html>