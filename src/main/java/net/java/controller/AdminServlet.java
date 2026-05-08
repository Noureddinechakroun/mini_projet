package net.java.controller;

import net.java.dao.AdminDao;
import javax.servlet.annotation.WebServlet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;

@WebServlet(name = "AdminServlet", urlPatterns = "/AdminServlet")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            AdminDao dao = new AdminDao();
            request.setAttribute("stats",  dao.getStats());
            request.setAttribute("users",  dao.getUsers());
            request.setAttribute("clubs",  dao.getClubs());
            request.setAttribute("events", dao.getEvents());
            dao.close();
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
        }
        request.getRequestDispatcher("/views/ADMIN.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String successMessage = null;
        try {
            AdminDao dao = new AdminDao();

            if ("addUser".equals(action)) {
                String clubId = request.getParameter("clubId");
                String role = request.getParameter("role");
                String password = request.getParameter("password");
                String confirmPassword = request.getParameter("confirmPassword");
                if (password == null || password.trim().isEmpty() || !password.equals(confirmPassword)) {
                    throw new IllegalArgumentException("Passwords do not match.");
                }
                Integer parsedClubId = (clubId != null && !clubId.isEmpty()) ? Integer.parseInt(clubId) : null;
                dao.addUser(
                    request.getParameter("firstname"),
                    request.getParameter("lastname"),
                    request.getParameter("email"),
                    password,
                    role,
                    parsedClubId
                );
                successMessage = getUserSuccessMessage(role, "added");

            } else if ("updateUser".equals(action)) {
                String clubId = request.getParameter("clubId");
                String password = request.getParameter("password");
                String confirmPassword = request.getParameter("confirmPassword");
                String role = request.getParameter("role");
                if (password != null && !password.trim().isEmpty() && !password.equals(confirmPassword)) {
                    throw new IllegalArgumentException("Passwords do not match.");
                }
                Integer parsedClubId = (clubId != null && !clubId.isEmpty()) ? Integer.parseInt(clubId) : null;
                dao.updateUser(
                    Integer.parseInt(request.getParameter("id")),
                    request.getParameter("firstname"),
                    request.getParameter("lastname"),
                    request.getParameter("email"),
                    password,
                    role,
                    parsedClubId
                );
                successMessage = getUserSuccessMessage(role, "updated");

            } else if ("deleteUser".equals(action)) {
                dao.deleteUser(Integer.parseInt(request.getParameter("id")));
                successMessage = getUserSuccessMessage(request.getParameter("role"), "deleted");

            } else if ("addClub".equals(action)) {
                dao.addClub(request.getParameter("name"), request.getParameter("description"));

            } else if ("updateClub".equals(action)) {
                dao.updateClub(
                    Integer.parseInt(request.getParameter("id")),
                    request.getParameter("name"),
                    request.getParameter("description")
                );

            } else if ("deleteClub".equals(action)) {
                dao.deleteClub(Integer.parseInt(request.getParameter("id")));

            } else if ("addEvent".equals(action)) {
                dao.addEvent(
                    request.getParameter("title"),
                    request.getParameter("description"),
                    request.getParameter("date"),
                    request.getParameter("location"),
                    Integer.parseInt(request.getParameter("idc"))
                );

            } else if ("updateEvent".equals(action)) {
                dao.updateEvent(
                    Integer.parseInt(request.getParameter("id")),
                    request.getParameter("title"),
                    request.getParameter("description"),
                    request.getParameter("date"),
                    request.getParameter("location"),
                    Integer.parseInt(request.getParameter("idc"))
                );

            } else if ("deleteEvent".equals(action)) {
                dao.deleteEvent(Integer.parseInt(request.getParameter("id")));
            }

            dao.close();
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/AdminServlet?error=" + e.getMessage());
            return;
        }

        String section = request.getParameter("section");
        if (section == null) section = "stats";
        String redirect = request.getContextPath() + "/AdminServlet?section=" + section;
        if (successMessage != null) {
            redirect += "&success=" + URLEncoder.encode(successMessage, "UTF-8");
        }
        response.sendRedirect(redirect);
    }

    private String getUserSuccessMessage(String role, String action) {
        String label = "Member";
        if ("ADMIN".equals(role)) {
            label = "Admin";
        } else if ("RESPONSABLE".equals(role)) {
            label = "Responsable";
        }
        return label + " " + action + " successfully";
    }
}
