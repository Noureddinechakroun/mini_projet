package net.java.controller;

import net.java.dao.EtudiantDao;
import net.java.model.SignUp;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "EtudiantServlet", urlPatterns = "/EtudiantServlet")
public class EtudiantServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("idu") == null || !"ETUDIANT".equals(session.getAttribute("role"))) {
			response.sendRedirect(request.getContextPath() + "/views/Login.jsp");
			return;
		}

		int idu = (int) session.getAttribute("idu");
		try {
			EtudiantDao dao = new EtudiantDao();
			SignUp student = dao.getStudentProfile(idu);
			int clubId = dao.getStudentClubId(idu);
			Map<String, Object> club = dao.getClubInfo(clubId);
			List<Map<String, Object>> events = dao.getEventsByClub(clubId);
			List<Map<String, Object>> responsables = dao.getResponsablesByClub(clubId);
			String sectionParam = request.getParameter("section");

			if ("events".equals(sectionParam)) {
				dao.markEventNotificationsAsRead(idu);
			}

			int selectedContactId = 0;
			String contactParam = request.getParameter("contact");
			if (contactParam != null && !contactParam.isEmpty()) {
				int requestedContactId = Integer.parseInt(contactParam);
				if (dao.isResponsableInStudentClub(idu, requestedContactId)) {
					selectedContactId = requestedContactId;
				}
			} else if ("messages".equals(sectionParam) && !responsables.isEmpty()) {
				selectedContactId = (int) responsables.get(0).get("idcr");
			}

			List<Map<String, Object>> messages = java.util.Collections.emptyList();
			if (selectedContactId > 0) {
				if ("messages".equals(sectionParam)) {
					dao.markResponsableMessagesAsRead(idu, selectedContactId);
				}
				messages = dao.getConversationMessages(idu, selectedContactId);
			}

			int unreadMessageCount = dao.getUnreadResponsableMessageCount(idu);
			List<Map<String, Object>> unreadMessages = dao.getUnreadResponsableMessages(idu);
			int unreadEventNotificationCount = dao.getUnreadEventNotificationCount(idu);
			List<Map<String, Object>> eventNotifications = dao.getEventNotificationsForStudent(idu, clubId);
			int notificationCount = unreadMessageCount + unreadEventNotificationCount;

			request.setAttribute("student", student);
			request.setAttribute("club", club);
			request.setAttribute("events", events);
			request.setAttribute("responsables", responsables);
			request.setAttribute("unreadMessageCount", unreadMessageCount);
			request.setAttribute("unreadMessages", unreadMessages);
			request.setAttribute("unreadEventNotificationCount", unreadEventNotificationCount);
			request.setAttribute("eventNotifications", eventNotifications);
			request.setAttribute("notificationCount", notificationCount);
			request.setAttribute("messages", messages);
			request.setAttribute("selectedContactId", selectedContactId);
			dao.lostConnection();
			request.getRequestDispatcher("/views/ETUDIANT.jsp").forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("errorMessage", "Erreur systeme: " + e.getMessage());
			request.getRequestDispatcher("/views/Login.jsp").forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("idu") == null || !"ETUDIANT".equals(session.getAttribute("role"))) {
			response.sendRedirect(request.getContextPath() + "/views/Login.jsp");
			return;
		}

		int idu = (int) session.getAttribute("idu");
		String action = request.getParameter("action");
		try {
			EtudiantDao dao = new EtudiantDao();
			if ("updateProfile".equals(action)) {
				dao.updateStudentProfile(
					idu,
					request.getParameter("firstname"),
					request.getParameter("lastname"),
					request.getParameter("email"),
					request.getParameter("password")
				);
			} else if ("sendMessage".equals(action)) {
				int idcr = Integer.parseInt(request.getParameter("idcr"));
				if (dao.isResponsableInStudentClub(idu, idcr)) {
					dao.sendMessageToResponsable(
						idu,
						idcr,
						request.getParameter("subject"),
						request.getParameter("content")
					);
				}
			}
			dao.lostConnection();
			String section = request.getParameter("section");
			if (section == null || section.isEmpty()) {
				section = "profile";
			}
			String redirect = request.getContextPath() + "/EtudiantServlet?section=" + section;
			String contact = request.getParameter("idcr");
			if (contact != null && !contact.isEmpty()) {
				redirect += "&contact=" + contact;
			}
			response.sendRedirect(redirect);
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("errorMessage", "Erreur systeme: " + e.getMessage());
			request.getRequestDispatcher("/views/Login.jsp").forward(request, response);
		}
	}
}
