package net.java.dao;

import net.java.model.Responsable;
import net.java.model.SignUp;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ResponsableDao {
	Connection conn;

    public ResponsableDao() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        this.conn = DriverManager.getConnection(
        	    "jdbc:mysql://localhost:3306/projet?serverTimezone=UTC",
        	    "root",
        	    ""
        	);
        ensureNotificationsTable();
        
    }

    public void lostConnection() throws SQLException {
        this.conn.close();
        
    }

    private void ensureNotificationsTable() throws SQLException {
    	Statement st = this.conn.createStatement();
    	st.executeUpdate(
    		"CREATE TABLE IF NOT EXISTS notifications (" +
    		"idn INT AUTO_INCREMENT PRIMARY KEY, " +
    		"idu INT NOT NULL, " +
    		"ide INT NOT NULL, " +
    		"title VARCHAR(255) NOT NULL, " +
    		"content TEXT, " +
    		"created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, " +
    		"is_read TINYINT NOT NULL DEFAULT 0, " +
    		"UNIQUE KEY uq_notification_user_event (idu, ide)" +
    		")"
    	);
    }

    public Responsable getDashboardData(int userId) throws SQLException {
    	Responsable responsable = new Responsable();
    	responsable.setIdu(userId);

    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT cr.idcr, cr.idc, u.first_name, u.last_name, c.name " +
    		"FROM club_responsables cr " +
    		"INNER JOIN users u ON u.idu = cr.idu " +
    		"INNER JOIN clubs c ON c.idc = cr.idc " +
    		"WHERE cr.idu = ?"
    	);
    	st.setInt(1, userId);
    	ResultSet res = st.executeQuery();

    	if (res.next()) {
    		responsable.setIdcr(res.getInt("idcr"));
    		responsable.setIdc(res.getInt("idc"));
    		responsable.setManagerName(res.getString("first_name") + " " + res.getString("last_name"));
    		responsable.setClubName(res.getString("name"));
    		responsable.setMemberCount(getMemberCountByClub(responsable.getIdc()));
    		responsable.setEventCount(getEventCountByClub(responsable.getIdc()));
    	}

    	return responsable;
    }

    public int getMemberCountByClub(int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("SELECT COUNT(*) FROM etudiant WHERE idc = ?");
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt(1);
    	}
    	return 0;
    }

    public int getEventCountByClub(int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("SELECT COUNT(*) FROM events WHERE idc = ?");
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt(1);
    	}
    	return 0;
    }

    public ArrayList<SignUp> getMembersByClub(int clubId) throws SQLException {
    	ArrayList<SignUp> members = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT u.idu, u.first_name, u.last_name, u.email, u.password " +
    		"FROM users u INNER JOIN etudiant e ON e.idu = u.idu " +
    		"WHERE e.idc = ? ORDER BY u.first_name, u.last_name"
    	);
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();

    	while (res.next()) {
    		SignUp member = new SignUp();
    		member.setIdu(res.getInt("idu"));
    		member.setFirstname(res.getString("first_name"));
    		member.setLastname(res.getString("last_name"));
    		member.setEmail(res.getString("email"));
    		member.setPassword(res.getString("password"));
    		member.setRole("ETUDIANT");
    		members.add(member);
    	}

    	return members;
    }

    public boolean isMemberInClub(int memberId, int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("SELECT 1 FROM etudiant WHERE idu = ? AND idc = ?");
    	st.setInt(1, memberId);
    	st.setInt(2, clubId);
    	ResultSet res = st.executeQuery();
    	return res.next();
    }

    public void addMemberToClub(String firstName, String lastName, String email, String password, int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"INSERT INTO users (first_name, last_name, email, password, role) VALUES (?,?,?,?,?)"
    	);
    	st.setString(1, firstName);
    	st.setString(2, lastName);
    	st.setString(3, email);
    	st.setString(4, password);
    	st.setString(5, "ETUDIANT");
    	st.executeUpdate();

    	PreparedStatement stUser = this.conn.prepareStatement("SELECT idu FROM users WHERE email=?");
    	stUser.setString(1, email);
    	ResultSet rs = stUser.executeQuery();
    	if (rs.next()) {
    		PreparedStatement stClub = this.conn.prepareStatement("INSERT INTO etudiant (idu, idc) VALUES (?, ?)");
    		stClub.setInt(1, rs.getInt(1));
    		stClub.setInt(2, clubId);
    		stClub.executeUpdate();
    	}
    }

    public void updateMember(int memberId, String firstName, String lastName, String email, String password) throws SQLException {
    	String query = "UPDATE users SET first_name=?, last_name=?, email=?";
    	if (password != null && !password.trim().isEmpty()) {
    		query += ", password=?";
    	}
    	query += " WHERE idu=?";

    	PreparedStatement st = this.conn.prepareStatement(query);
    	st.setString(1, firstName);
    	st.setString(2, lastName);
    	st.setString(3, email);
    	if (password != null && !password.trim().isEmpty()) {
    		st.setString(4, password);
    		st.setInt(5, memberId);
    	} else {
    		st.setInt(4, memberId);
    	}
    	st.executeUpdate();
    }

    public void deleteMember(int memberId) throws SQLException {
    	PreparedStatement st1 = this.conn.prepareStatement("DELETE FROM etudiant WHERE idu = ?");
    	st1.setInt(1, memberId);
    	st1.executeUpdate();

    	PreparedStatement st2 = this.conn.prepareStatement("DELETE FROM users WHERE idu = ?");
    	st2.setInt(1, memberId);
    	st2.executeUpdate();
    }

    public List<Map<String, Object>> getEventsByClub(int clubId) throws SQLException {
    	List<Map<String, Object>> events = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT ide, title, description, date, location, idc FROM events WHERE idc = ? ORDER BY date DESC"
    	);
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	while (res.next()) {
    		Map<String, Object> event = new HashMap<>();
    		event.put("ide", res.getInt("ide"));
    		event.put("title", res.getString("title"));
    		event.put("description", res.getString("description"));
    		event.put("date", res.getString("date"));
    		event.put("location", res.getString("location"));
    		event.put("idc", res.getInt("idc"));
    		events.add(event);
    	}
    	return events;
    }

    public boolean isEventInClub(int eventId, int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("SELECT 1 FROM events WHERE ide = ? AND idc = ?");
    	st.setInt(1, eventId);
    	st.setInt(2, clubId);
    	ResultSet res = st.executeQuery();
    	return res.next();
    }

    public void addEventToClub(String title, String description, String date, String location, int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"INSERT INTO events (title, description, date, location, idc) VALUES (?,?,?,?,?)",
    		Statement.RETURN_GENERATED_KEYS
    	);
    	st.setString(1, title);
    	st.setString(2, description);
    	st.setString(3, date);
    	st.setString(4, location);
    	st.setInt(5, clubId);
    	st.executeUpdate();

    	ResultSet keys = st.getGeneratedKeys();
    	if (keys.next()) {
    		sendEventNotificationsToClub(keys.getInt(1), title, description, date, location, clubId);
    	}
    }

    private void sendEventNotificationsToClub(int eventId, String title, String description, String date, String location, int clubId) throws SQLException {
    	PreparedStatement members = this.conn.prepareStatement("SELECT idu FROM etudiant WHERE idc = ?");
    	members.setInt(1, clubId);
    	ResultSet res = members.executeQuery();

    	PreparedStatement notification = this.conn.prepareStatement(
    		"INSERT IGNORE INTO notifications (idu, ide, title, content, created_at, is_read) VALUES (?, ?, ?, ?, NOW(), 0)"
    	);
    	String content = "New event on " + date + " at " + location + ". " + description;
    	while (res.next()) {
    		notification.setInt(1, res.getInt("idu"));
    		notification.setInt(2, eventId);
    		notification.setString(3, title);
    		notification.setString(4, content);
    		notification.addBatch();
    	}
    	notification.executeBatch();
    }

    public void updateEvent(int eventId, String title, String description, String date, String location, int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"UPDATE events SET title=?, description=?, date=?, location=?, idc=? WHERE ide=?"
    	);
    	st.setString(1, title);
    	st.setString(2, description);
    	st.setString(3, date);
    	st.setString(4, location);
    	st.setInt(5, clubId);
    	st.setInt(6, eventId);
    	st.executeUpdate();
    }

    public void deleteEvent(int eventId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("DELETE FROM events WHERE ide = ?");
    	st.setInt(1, eventId);
    	st.executeUpdate();
    }

    public List<Map<String, Object>> getStudentContacts(int idcr) throws SQLException {
    	List<Map<String, Object>> contacts = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT u.idu, u.first_name, u.last_name, u.email, " +
    		"COALESCE(SUM(CASE WHEN m.is_read = 0 THEN 1 ELSE 0 END), 0) AS unread_count " +
    		"FROM club_responsables cr " +
    		"INNER JOIN etudiant e ON e.idc = cr.idc " +
    		"INNER JOIN users u ON u.idu = e.idu " +
    		"LEFT JOIN messages m ON m.idcr = cr.idcr AND m.idm = u.idu " +
    		"WHERE cr.idcr = ? AND u.role = 'ETUDIANT' " +
    		"GROUP BY u.idu, u.first_name, u.last_name, u.email " +
    		"ORDER BY u.first_name, u.last_name"
    	);
    	st.setInt(1, idcr);
    	ResultSet res = st.executeQuery();
    	while (res.next()) {
    		Map<String, Object> contact = new HashMap<>();
    		contact.put("idu", res.getInt("idu"));
    		contact.put("name", res.getString("first_name") + " " + res.getString("last_name"));
    		contact.put("email", res.getString("email"));
    		contact.put("unreadCount", res.getInt("unread_count"));
    		contacts.add(contact);
    	}
    	return contacts;
    }

    public boolean isStudentManagedByResponsable(int idcr, int studentId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT 1 FROM club_responsables cr " +
    		"INNER JOIN etudiant e ON e.idc = cr.idc " +
    		"INNER JOIN users u ON u.idu = e.idu " +
    		"WHERE cr.idcr = ? AND e.idu = ? AND u.role = 'ETUDIANT'"
    	);
    	st.setInt(1, idcr);
    	st.setInt(2, studentId);
    	ResultSet res = st.executeQuery();
    	return res.next();
    }

    public List<Map<String, Object>> getConversationMessages(int idcr, int studentId) throws SQLException {
    	List<Map<String, Object>> messages = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT m.idmess, m.idm, m.idcr, m.subject, m.content, m.sent_at, m.is_read " +
    		"FROM messages m " +
    		"INNER JOIN users u ON u.idu = m.idm " +
    		"INNER JOIN etudiant e ON e.idu = u.idu " +
    		"INNER JOIN club_responsables cr ON cr.idcr = m.idcr AND cr.idc = e.idc " +
    		"WHERE m.idcr = ? AND m.idm = ? AND u.role = 'ETUDIANT' " +
    		"ORDER BY m.sent_at ASC, m.idmess ASC"
    	);
    	st.setInt(1, idcr);
    	st.setInt(2, studentId);
    	ResultSet res = st.executeQuery();
    	while (res.next()) {
    		Map<String, Object> message = new HashMap<>();
    		int status = res.getInt("is_read");
    		message.put("idmess", res.getInt("idmess"));
    		message.put("subject", res.getString("subject"));
    		message.put("content", res.getString("content"));
    		message.put("sent_at", res.getString("sent_at"));
    		message.put("is_read", status);
    		message.put("sender", (status == 0 || status == 1) ? "ETUDIANT" : "RESPONSABLE");
    		messages.add(message);
    	}
    	return messages;
    }

    public void markStudentMessagesAsRead(int idcr, int studentId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"UPDATE messages m " +
    		"INNER JOIN users u ON u.idu = m.idm " +
    		"SET m.is_read = 1 " +
    		"WHERE m.idcr = ? AND m.idm = ? AND m.is_read = 0 AND u.role = 'ETUDIANT'"
    	);
    	st.setInt(1, idcr);
    	st.setInt(2, studentId);
    	st.executeUpdate();
    }

    public void sendReplyToStudent(int idcr, int studentId, String subject, String content) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"INSERT INTO messages (idm, idcr, subject, content, sent_at, is_read) VALUES (?,?,?,?,NOW(),?)"
    	);
    	st.setInt(1, studentId);
    	st.setInt(2, idcr);
    	st.setString(3, subject);
    	st.setString(4, content);
    	st.setInt(5, 2);
    	st.executeUpdate();
    }
}
