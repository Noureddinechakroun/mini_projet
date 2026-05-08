package net.java.controller;

import net.java.dao.SignUpDao;
import net.java.model.Clubs;
import net.java.model.SignUp;

import javax.servlet.annotation.WebServlet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

@WebServlet(name = "SignUpServlet", urlPatterns = "/SignUpServlet")
public class SignUpServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public SignUpServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadClubs(request);
        request.getRequestDispatcher("/views/SignUp.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String firstname = request.getParameter("firstname");
            String lastname = request.getParameter("lastname");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            String role = request.getParameter("role");
            String club = request.getParameter("club");

            if (password == null || password.trim().isEmpty() || !password.equals(confirmPassword)) {
                loadClubs(request);
                request.setAttribute("errorMessage", "Les mots de passe ne correspondent pas.");
                request.getRequestDispatcher("/views/SignUp.jsp").forward(request, response);
                return;
            }

            SignUp sp = new SignUp(firstname, lastname, email, password, role);
            SignUpDao dao = new SignUpDao();

            boolean userExists = dao.userExist(sp);

            if (!userExists) {
                boolean userAdded = dao.addUser(sp);
                if (userAdded) {
                    if (club != null && !club.isEmpty()) {
                        Clubs clubObj = new Clubs(club, null);
                        dao.addUserToClub(sp, dao.getIdClub(clubObj));
                    }

                    loadClubs(request);
                    request.setAttribute("successMessage", "Compte cree avec succes ! Veuillez vous connecter.");
                    request.getRequestDispatcher("/views/SignUp.jsp").forward(request, response);
                    return;
                }
            }

            loadClubs(request);
            request.setAttribute("errorMessage", "Cet email est deja enregistre !");
            request.getRequestDispatcher("/views/SignUp.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            loadClubs(request);
            request.setAttribute("errorMessage", "Erreur: " + e.getMessage());
            request.getRequestDispatcher("/views/SignUp.jsp").forward(request, response);
        }
    }

    private void loadClubs(HttpServletRequest request) {
        try {
            SignUpDao dao = new SignUpDao();
            List<String> clubs = dao.getClubNames();
            request.setAttribute("clubs", clubs);
            dao.lostConnection();
        } catch (Exception e) {
            request.setAttribute("clubs", Collections.emptyList());
        }
    }
}
