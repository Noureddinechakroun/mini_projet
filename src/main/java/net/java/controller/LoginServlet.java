package net.java.controller;

import net.java.dao.LoginDao;
import net.java.model.Login;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "LoginServlet", urlPatterns = "/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoginServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/Login.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        LoginDao dao = null;
        try {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            Login log = new Login(email, password);
            dao = new LoginDao();

            if (dao.exist(log)) {
                HttpSession session = request.getSession(true);
                int userId = dao.getUserId(log);
                String role = dao.getUserRole(log);

                if ("ADMIN".equals(role)) {
                    session.setAttribute("idu", userId);
                    session.setAttribute("role", "ADMIN");
                    response.sendRedirect(request.getContextPath() + "/AdminServlet?section=stats");
                } else if ("RESPONSABLE".equals(role)) {
                    session.setAttribute("idu", userId);
                    session.setAttribute("role", "RESPONSABLE");
                    response.sendRedirect(request.getContextPath() + "/ResponsableServlet");
                } else if ("ETUDIANT".equals(role)) {
                    session.setAttribute("idu", userId);
                    session.setAttribute("role", "ETUDIANT");
                    response.sendRedirect(request.getContextPath() + "/EtudiantServlet");
                }
            } else {
                request.setAttribute("errorMessage", "Email ou mot de passe incorrect");
                request.getRequestDispatcher("/views/Login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Erreur systeme: " + e.getMessage());
            request.getRequestDispatcher("/views/Login.jsp").forward(request, response);
        } finally {
            if (dao != null) {
                try {
                    dao.lostConnection();
                } catch (SQLException ignored) {
                }
            }
        }
    }
}
