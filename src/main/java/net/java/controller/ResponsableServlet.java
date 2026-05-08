package net.java.controller;

import net.java.dao.ResponsableDao;
import net.java.model.Responsable;
import net.java.model.SignUp;

import java.io.IOException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ResponsableServlet", urlPatterns = "/ResponsableServlet")
public class ResponsableServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public ResponsableServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("idu") == null || !"RESPONSABLE".equals(session.getAttribute("role"))) {
			response.sendRedirect(request.getContextPath() + "/views/Login.jsp");
			return;
		}

		int idu = (int) session.getAttribute("idu");
		try {
			ResponsableDao dao = new ResponsableDao();
			Responsable responsable = dao.getDashboardData(idu);
			ArrayList<SignUp> members = dao.getMembersByClub(responsable.getIdc());
			List<Map<String, Object>> events = dao.getEventsByClub(responsable.getIdc());
			List<Map<String, Object>> studentContacts = dao.getStudentContacts(responsable.getIdcr());

			int selectedStudentId = 0;
			String studentParam = request.getParameter("student");
			if (studentParam != null && !studentParam.isEmpty()) {
				int requestedStudentId = Integer.parseInt(studentParam);
				if (dao.isStudentManagedByResponsable(responsable.getIdcr(), requestedStudentId)) {
					selectedStudentId = requestedStudentId;
				}
			} else if (!studentContacts.isEmpty()) {
				selectedStudentId = (int) studentContacts.get(0).get("idu");
			}

			List<Map<String, Object>> messages = java.util.Collections.emptyList();
			if (selectedStudentId > 0) {
				dao.markStudentMessagesAsRead(responsable.getIdcr(), selectedStudentId);
				messages = dao.getConversationMessages(responsable.getIdcr(), selectedStudentId);
			}

			request.setAttribute("responsable", responsable);
			request.setAttribute("members", members);
			request.setAttribute("events", events);
			request.setAttribute("studentContacts", studentContacts);
			request.setAttribute("messages", messages);
			request.setAttribute("selectedStudentId", selectedStudentId);
			dao.lostConnection();
			request.getRequestDispatcher("/views/RESPONSABLE.jsp").forward(request, response);
		} catch (Exception e) {
	        e.printStackTrace();
	        request.setAttribute("errorMessage", "Erreur systeme: " + e.getMessage());
	        request.getRequestDispatcher("/views/Login.jsp").forward(request, response);
	    }
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("idu") == null || !"RESPONSABLE".equals(session.getAttribute("role"))) {
			response.sendRedirect(request.getContextPath() + "/views/Login.jsp");
			return;
		}

		int idu = (int) session.getAttribute("idu");
		String action = request.getParameter("action");
		String successMessage = null;

		try {
			ResponsableDao dao = new ResponsableDao();
			Responsable responsable = dao.getDashboardData(idu);
			int clubId = responsable.getIdc();

			if ("addMember".equals(action)) {
				String password = request.getParameter("password");
				String confirmPassword = request.getParameter("confirmPassword");
				if (password == null || password.trim().isEmpty() || !password.equals(confirmPassword)) {
					throw new IllegalArgumentException("Passwords do not match.");
				}
				dao.addMemberToClub(
					request.getParameter("firstname"),
					request.getParameter("lastname"),
					request.getParameter("email"),
					password,
					clubId
				);
				successMessage = "Member added successfully";
			} else if ("updateMember".equals(action)) {
				int memberId = Integer.parseInt(request.getParameter("id"));
				String password = request.getParameter("password");
				String confirmPassword = request.getParameter("confirmPassword");
				if (password != null && !password.trim().isEmpty() && !password.equals(confirmPassword)) {
					throw new IllegalArgumentException("Passwords do not match.");
				}
				if (dao.isMemberInClub(memberId, clubId)) {
					dao.updateMember(
						memberId,
						request.getParameter("firstname"),
						request.getParameter("lastname"),
						request.getParameter("email"),
						password
					);
					successMessage = "Member updated successfully";
				}
			} else if ("deleteMember".equals(action)) {
				int memberId = Integer.parseInt(request.getParameter("id"));
				if (dao.isMemberInClub(memberId, clubId)) {
					dao.deleteMember(memberId);
					successMessage = "Member deleted successfully";
				}
			} else if ("addEvent".equals(action)) {
				dao.addEventToClub(
					request.getParameter("title"),
					request.getParameter("description"),
					request.getParameter("date"),
					request.getParameter("location"),
					clubId
				);
			} else if ("updateEvent".equals(action)) {
				int eventId = Integer.parseInt(request.getParameter("id"));
				if (dao.isEventInClub(eventId, clubId)) {
					dao.updateEvent(
						eventId,
						request.getParameter("title"),
						request.getParameter("description"),
						request.getParameter("date"),
						request.getParameter("location"),
						clubId
					);
				}
			} else if ("deleteEvent".equals(action)) {
				int eventId = Integer.parseInt(request.getParameter("id"));
				if (dao.isEventInClub(eventId, clubId)) {
					dao.deleteEvent(eventId);
				}
			} else if ("sendReply".equals(action)) {
				int studentId = Integer.parseInt(request.getParameter("studentId"));
				if (dao.isStudentManagedByResponsable(responsable.getIdcr(), studentId)) {
					dao.sendReplyToStudent(
						responsable.getIdcr(),
						studentId,
						request.getParameter("subject"),
						request.getParameter("content")
					);
				}
			}

			dao.lostConnection();
			String section = request.getParameter("section");
			if (section == null || section.isEmpty()) {
				section = "stats";
			}
			String redirect = request.getContextPath() + "/ResponsableServlet?section=" + section;
			String student = request.getParameter("studentId");
			if (student != null && !student.isEmpty()) {
				redirect += "&student=" + student;
			}
			if (successMessage != null) {
				redirect += "&success=" + URLEncoder.encode(successMessage, "UTF-8");
			}
			response.sendRedirect(redirect);
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("errorMessage", "Erreur systeme: " + e.getMessage());
			request.getRequestDispatcher("/views/Login.jsp").forward(request, response);
		}
	}
}
