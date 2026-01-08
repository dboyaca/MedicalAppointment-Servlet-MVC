package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import access.MedicalAppointmentDAO;
import model.MedicalAppointment;

@WebServlet("/")
public class MedicalAppointmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MedicalAppointmentDAO medicalAppointmentDAO;

    public void init() {
        medicalAppointmentDAO = new MedicalAppointmentDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "insert":
                    insertAppointment(request, response);
                    break;
                case "update":
                    updateAppointment(request, response);
                    break;
                default:
                    listAppointments(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    showNewForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteAppointment(request, response);
                    break;
                default:
                    listAppointments(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    private void listAppointments(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<MedicalAppointment> listAppointments = medicalAppointmentDAO.getAllAppointments();
        request.setAttribute("listAppointments", listAppointments);
        RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        MedicalAppointment existingAppointment = medicalAppointmentDAO.getAppointmentById(id);
        RequestDispatcher dispatcher = request.getRequestDispatcher("appointment-form.jsp");
        request.setAttribute("appointment", existingAppointment);
        dispatcher.forward(request, response);
    }

    private void insertAppointment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int idPet = Integer.parseInt(request.getParameter("idPet"));
        int idDoctor = Integer.parseInt(request.getParameter("idDoctor"));
        String startTimeStr = request.getParameter("startTime");
        String endTimeStr = request.getParameter("endTime");
        String state = request.getParameter("state");

        LocalDateTime startTime = LocalDateTime.parse(startTimeStr);
        LocalDateTime endTime = LocalDateTime.parse(endTimeStr);

        MedicalAppointment newAppointment = new MedicalAppointment(0, idPet, idDoctor, startTime, endTime, state);
        medicalAppointmentDAO.insertAppointment(newAppointment);
        response.sendRedirect("list");
    }

    private void updateAppointment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String state = request.getParameter("state");

        medicalAppointmentDAO.updateStateAppointmentById(id, state);
        response.sendRedirect("list");
    }

    private void deleteAppointment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        medicalAppointmentDAO.deleteAppointmentById(id);
        response.sendRedirect("list");
    }
}