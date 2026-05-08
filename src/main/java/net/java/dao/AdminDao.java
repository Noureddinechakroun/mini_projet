package net.java.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminDao {
    Connection conn;

    public AdminDao() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        this.conn = DriverManager.getConnection(
        	    "jdbc:mysql://localhost:3306/projet?serverTimezone=UTC",
        	    "root",
        	    ""
        	);
    }

    private int getCount(String query) throws SQLException {
    	PreparedStatement st = conn.prepareStatement(query);
    	ResultSet r = st.executeQuery();
    	if (r.next()) {
    		return r.getInt(1);
    	}
    	return 0;
    }

    private int getUserIdByEmail(String email) throws SQLException {
    	PreparedStatement st = conn.prepareStatement("SELECT idu FROM users WHERE email=?");
    	st.setString(1, email);
    	ResultSet rs = st.executeQuery();
    	if (rs.next()) {
    		return rs.getInt("idu");
    	}
    	return -1;
    }

    private void removeUserFromClubTables(int userId) throws SQLException {
    	PreparedStatement st1 = conn.prepareStatement("DELETE FROM etudiant WHERE idu = ?");
    	st1.setInt(1, userId);
    	st1.executeUpdate();

    	PreparedStatement st2 = conn.prepareStatement("DELETE FROM club_responsables WHERE idu = ?");
    	st2.setInt(1, userId);
    	st2.executeUpdate();
    }

    private void addUserToClubTable(int userId, String role, Integer clubId) throws SQLException {
    	if (clubId == null || clubId <= 0) {
    		return;
    	}

    	if ("ETUDIANT".equals(role)) {
    		PreparedStatement st = conn.prepareStatement("INSERT INTO etudiant (idu, idc) VALUES (?, ?)");
    		st.setInt(1, userId);
    		st.setInt(2, clubId);
    		st.executeUpdate();
    	} else if ("RESPONSABLE".equals(role)) {
    		PreparedStatement st = conn.prepareStatement("INSERT INTO club_responsables (idu, idc) VALUES (?, ?)");
    		st.setInt(1, userId);
    		st.setInt(2, clubId);
    		st.executeUpdate();
    	}
    }

    public Map<String, Object> getStats() throws SQLException {
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalUsers", getCount("SELECT COUNT(*) FROM users"));
        stats.put("totalEtudiants", getCount("SELECT COUNT(*) FROM users WHERE role='ETUDIANT'"));
        stats.put("totalResponsables", getCount("SELECT COUNT(*) FROM users WHERE role='RESPONSABLE'"));
        stats.put("totalClubs", getCount("SELECT COUNT(*) FROM clubs"));
        stats.put("totalEvents", getCount("SELECT COUNT(*) FROM events"));

        PreparedStatement st = conn.prepareStatement(
            "SELECT c.name, COUNT(e.idu) as cnt FROM clubs c " +
            "LEFT JOIN etudiant e ON c.idc=e.idc GROUP BY c.idc, c.name"
        );
        ResultSet r = st.executeQuery();
        List<Map<String, Object>> membersPerClub = new ArrayList<>();
        while (r.next()) {
            Map<String, Object> row = new HashMap<>();
            row.put("name", r.getString("name"));
            row.put("count", r.getInt("cnt"));
            membersPerClub.add(row);
        }
        stats.put("membersPerClub", membersPerClub);

        st = conn.prepareStatement(
            "SELECT title, date, location FROM events WHERE date >= NOW() ORDER BY date ASC LIMIT 5"
        );
        r = st.executeQuery();
        List<Map<String, Object>> upcomingEvents = new ArrayList<>();
        while (r.next()) {
            Map<String, Object> row = new HashMap<>();
            row.put("title", r.getString("title"));
            row.put("date", r.getString("date"));
            row.put("location", r.getString("location"));
            upcomingEvents.add(row);
        }
        stats.put("upcomingEvents", upcomingEvents);

        return stats;
    }

    public List<Map<String, Object>> getUsers() throws SQLException {
        PreparedStatement st = conn.prepareStatement(
            "SELECT u.idu, u.first_name, u.last_name, u.email, u.role, " +
            "CASE " +
            "  WHEN u.role = 'ETUDIANT' THEN (SELECT c.name FROM clubs c INNER JOIN etudiant e ON c.idc = e.idc WHERE e.idu = u.idu) " +
            "  WHEN u.role = 'RESPONSABLE' THEN (SELECT c.name FROM clubs c INNER JOIN club_responsables cr ON c.idc = cr.idc WHERE cr.idu = u.idu) " +
            "  ELSE NULL " +
            "END as club_name FROM users u"
        );
        ResultSet r = st.executeQuery();
        List<Map<String, Object>> users = new ArrayList<>();
        while (r.next()) {
            Map<String, Object> u = new HashMap<>();
            u.put("idu", r.getInt("idu"));
            u.put("first_name", r.getString("first_name"));
            u.put("last_name", r.getString("last_name"));
            u.put("email", r.getString("email"));
            u.put("role", r.getString("role"));
            u.put("clubName", r.getString("club_name"));
            users.add(u);
        }
        return users;
    }

    public List<Map<String, Object>> getClubs() throws SQLException {
        PreparedStatement st = conn.prepareStatement("SELECT idc, name, description FROM clubs");
        ResultSet r = st.executeQuery();
        List<Map<String, Object>> clubs = new ArrayList<>();
        while (r.next()) {
            Map<String, Object> c = new HashMap<>();
            c.put("idc", r.getInt("idc"));
            c.put("name", r.getString("name"));
            c.put("description", r.getString("description"));
            clubs.add(c);
        }
        return clubs;
    }

    public List<Map<String, Object>> getEvents() throws SQLException {
        PreparedStatement st = conn.prepareStatement(
            "SELECT e.ide, e.title, e.date, e.location, e.idc, c.name as club_name " +
            "FROM events e LEFT JOIN clubs c ON e.idc = c.idc ORDER BY e.date DESC"
        );
        ResultSet r = st.executeQuery();
        List<Map<String, Object>> events = new ArrayList<>();
        while (r.next()) {
            Map<String, Object> e = new HashMap<>();
            e.put("ide", r.getInt("ide"));
            e.put("title", r.getString("title"));
            e.put("date", r.getString("date"));
            e.put("location", r.getString("location"));
            e.put("idc", r.getInt("idc"));
            e.put("clubName", r.getString("club_name"));
            events.add(e);
        }
        return events;
    }

    public void addUser(String fn, String ln, String em, String pw, String role, Integer clubId) throws SQLException {
        PreparedStatement st = conn.prepareStatement(
            "INSERT INTO users (first_name, last_name, email, password, role) VALUES (?,?,?,?,?)"
        );
        st.setString(1, fn);
        st.setString(2, ln);
        st.setString(3, em);
        st.setString(4, pw);
        st.setString(5, role);
        st.executeUpdate();

        addUserToClubTable(getUserIdByEmail(em), role, clubId);
    }

    public void updateUser(int id, String fn, String ln, String em, String pw, String role, Integer clubId) throws SQLException {
        String query = "UPDATE users SET first_name=?, last_name=?, email=?, role=?";
        if (pw != null && !pw.trim().isEmpty()) {
        	query += ", password=?";
        }
        query += " WHERE idu=?";

        PreparedStatement st = conn.prepareStatement(query);
        st.setString(1, fn);
        st.setString(2, ln);
        st.setString(3, em);
        st.setString(4, role);
        if (pw != null && !pw.trim().isEmpty()) {
            st.setString(5, pw);
            st.setInt(6, id);
        } else {
            st.setInt(5, id);
        }
        st.executeUpdate();

        removeUserFromClubTables(id);
        addUserToClubTable(id, role, clubId);
    }

    public void deleteUser(int id) throws SQLException {
        removeUserFromClubTables(id);
        PreparedStatement st = conn.prepareStatement("DELETE FROM users WHERE idu = ?");
        st.setInt(1, id);
        st.executeUpdate();
    }

    public void addClub(String name, String desc) throws SQLException {
        PreparedStatement st = conn.prepareStatement("INSERT INTO clubs (name, description) VALUES (?,?)");
        st.setString(1, name);
        st.setString(2, desc);
        st.executeUpdate();
    }

    public void updateClub(int id, String name, String desc) throws SQLException {
        PreparedStatement st = conn.prepareStatement("UPDATE clubs SET name=?, description=? WHERE idc=?");
        st.setString(1, name);
        st.setString(2, desc);
        st.setInt(3, id);
        st.executeUpdate();
    }

    public void deleteClub(int id) throws SQLException {
        PreparedStatement st1 = conn.prepareStatement("DELETE FROM etudiant WHERE idc = ?");
        st1.setInt(1, id);
        st1.executeUpdate();

        PreparedStatement st2 = conn.prepareStatement("DELETE FROM club_responsables WHERE idc = ?");
        st2.setInt(1, id);
        st2.executeUpdate();

        PreparedStatement st3 = conn.prepareStatement("DELETE FROM events WHERE idc = ?");
        st3.setInt(1, id);
        st3.executeUpdate();

        PreparedStatement st4 = conn.prepareStatement("DELETE FROM clubs WHERE idc = ?");
        st4.setInt(1, id);
        st4.executeUpdate();
    }

    public void addEvent(String title, String desc, String date, String location, int idc) throws SQLException {
        PreparedStatement st = conn.prepareStatement(
            "INSERT INTO events (title, description, date, location, idc) VALUES (?,?,?,?,?)"
        );
        st.setString(1, title);
        st.setString(2, desc);
        st.setString(3, date);
        st.setString(4, location);
        st.setInt(5, idc);
        st.executeUpdate();
    }

    public void updateEvent(int id, String title, String desc, String date, String location, int idc) throws SQLException {
        PreparedStatement st = conn.prepareStatement(
            "UPDATE events SET title=?, description=?, date=?, location=?, idc=? WHERE ide=?"
        );
        st.setString(1, title);
        st.setString(2, desc);
        st.setString(3, date);
        st.setString(4, location);
        st.setInt(5, idc);
        st.setInt(6, id);
        st.executeUpdate();
    }

    public void deleteEvent(int id) throws SQLException {
        PreparedStatement st = conn.prepareStatement("DELETE FROM events WHERE ide = ?");
        st.setInt(1, id);
        st.executeUpdate();
    }

    public void close() {
        try {
            if (conn != null && !conn.isClosed()) {
            	conn.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
