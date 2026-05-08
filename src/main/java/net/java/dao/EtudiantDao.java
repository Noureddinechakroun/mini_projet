package net.java.dao;

import net.java.model.SignUp;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class EtudiantDao {
	Connection conn;

    public EtudiantDao() throws SQLException, ClassNotFoundException {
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

    public SignUp getStudentProfile(int userId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT idu, first_name, last_name, email, password, role FROM users WHERE idu = ?"
    	);
    	st.setInt(1, userId);
    	ResultSet res = st.executeQuery();
    	SignUp student = new SignUp();
    	if (res.next()) {
    		student.setIdu(res.getInt("idu"));
    		student.setFirstname(res.getString("first_name"));
    		student.setLastname(res.getString("last_name"));
    		student.setEmail(res.getString("email"));
    		student.setPassword(res.getString("password"));
    		student.setRole(res.getString("role"));
    	}
    	return student;
    }

    public int getStudentClubId(int userId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("SELECT idc FROM etudiant WHERE idu = ?");
    	st.setInt(1, userId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt("idc");
    	}
    	return 0;
    }

    public Map<String, Object> getClubInfo(int clubId) throws SQLException {
    	Map<String, Object> club = new HashMap<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT idc, name, description FROM clubs WHERE idc = ?"
    	);
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		club.put("idc", res.getInt("idc"));
    		club.put("name", res.getString("name"));
    		club.put("description", res.getString("description"));
    	}
    	club.put("memberCount", getClubMemberCount(clubId));
    	club.put("eventCount", getClubEventCount(clubId));
    	return club;
    }

    public int getClubMemberCount(int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("SELECT COUNT(*) FROM etudiant WHERE idc = ?");
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt(1);
    	}
    	return 0;
    }

    public int getClubEventCount(int clubId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement("SELECT COUNT(*) FROM events WHERE idc = ?");
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt(1);
    	}
    	return 0;
    }

    public List<Map<String, Object>> getEventsByClub(int clubId) throws SQLException {
    	List<Map<String, Object>> events = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT ide, title, description, date, location FROM events WHERE idc = ? ORDER BY date DESC"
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
    		events.add(event);
    	}
    	return events;
    }

    public Map<String, Object> getNextEventByClub(int clubId) throws SQLException {
    	Map<String, Object> event = new HashMap<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT ide, title, description, date, location " +
    		"FROM events WHERE idc = ? AND date >= NOW() " +
    		"ORDER BY date ASC LIMIT 1"
    	);
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		event.put("ide", res.getInt("ide"));
    		event.put("title", res.getString("title"));
    		event.put("description", res.getString("description"));
    		event.put("date", res.getString("date"));
    		event.put("location", res.getString("location"));
    	}
    	return event;
    }

    public int getUnreadResponsableMessageCount(int studentId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT COUNT(*) FROM messages WHERE idm = ? AND is_read = 2"
    	);
    	st.setInt(1, studentId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt(1);
    	}
    	return 0;
    }

    public int getUnreadEventNotificationCount(int studentId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT COUNT(*) FROM notifications WHERE idu = ? AND is_read = 0"
    	);
    	st.setInt(1, studentId);
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt(1);
    	}
    	return 0;
    }

    public List<Map<String, Object>> getEventNotificationsForStudent(int studentId, int clubId) throws SQLException {
    	List<Map<String, Object>> notifications = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT e.ide, e.title, e.description, e.date, e.location, " +
    		"COALESCE(n.is_read, 1) AS is_read, n.created_at " +
    		"FROM events e " +
    		"LEFT JOIN notifications n ON n.ide = e.ide AND n.idu = ? " +
    		"WHERE e.idc = ? ORDER BY e.date DESC, e.ide DESC"
    	);
    	st.setInt(1, studentId);
    	st.setInt(2, clubId);
    	ResultSet res = st.executeQuery();
    	while (res.next()) {
    		Map<String, Object> notification = new HashMap<>();
    		notification.put("ide", res.getInt("ide"));
    		notification.put("title", res.getString("title"));
    		notification.put("description", res.getString("description"));
    		notification.put("date", res.getString("date"));
    		notification.put("location", res.getString("location"));
    		notification.put("isUnread", res.getInt("is_read") == 0);
    		notifications.add(notification);
    	}
    	return notifications;
    }

    public void markEventNotificationsAsRead(int studentId) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"UPDATE notifications SET is_read = 1 WHERE idu = ? AND is_read = 0"
    	);
    	st.setInt(1, studentId);
    	st.executeUpdate();
    }

    public List<Map<String, Object>> getUnreadResponsableMessages(int studentId) throws SQLException {
    	List<Map<String, Object>> notifications = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT m.idmess, m.idcr, m.subject, m.content, m.sent_at, u.first_name, u.last_name " +
    		"FROM messages m " +
    		"INNER JOIN club_responsables cr ON cr.idcr = m.idcr " +
    		"INNER JOIN users u ON u.idu = cr.idu " +
    		"WHERE m.idm = ? AND m.is_read = 2 " +
    		"ORDER BY m.sent_at DESC, m.idmess DESC LIMIT 5"
    	);
    	st.setInt(1, studentId);
    	ResultSet res = st.executeQuery();
    	while (res.next()) {
    		Map<String, Object> notification = new HashMap<>();
    		notification.put("idmess", res.getInt("idmess"));
    		notification.put("idcr", res.getInt("idcr"));
    		notification.put("subject", res.getString("subject"));
    		notification.put("content", res.getString("content"));
    		notification.put("sent_at", res.getString("sent_at"));
    		notification.put("senderName", res.getString("first_name") + " " + res.getString("last_name"));
    		notifications.add(notification);
    	}
    	return notifications;
    }

    public List<Map<String, Object>> getResponsablesByClub(int clubId) throws SQLException {
    	List<Map<String, Object>> responsables = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT cr.idcr, u.idu, u.first_name, u.last_name, u.email " +
    		"FROM club_responsables cr INNER JOIN users u ON u.idu = cr.idu " +
    		"WHERE cr.idc = ? AND u.role = 'RESPONSABLE' ORDER BY u.first_name, u.last_name"
    	);
    	st.setInt(1, clubId);
    	ResultSet res = st.executeQuery();
    	while (res.next()) {
    		Map<String, Object> responsable = new HashMap<>();
    		responsable.put("idcr", res.getInt("idcr"));
    		responsable.put("idu", res.getInt("idu"));
    		responsable.put("name", res.getString("first_name") + " " + res.getString("last_name"));
    		responsable.put("email", res.getString("email"));
    		responsables.add(responsable);
    	}
    	return responsables;
    }

    public boolean isResponsableInStudentClub(int studentId, int idcr) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT 1 FROM etudiant e " +
    		"INNER JOIN club_responsables cr ON cr.idc = e.idc " +
    		"INNER JOIN users u ON u.idu = cr.idu " +
    		"WHERE e.idu = ? AND cr.idcr = ? AND u.role = 'RESPONSABLE'"
    	);
    	st.setInt(1, studentId);
    	st.setInt(2, idcr);
    	ResultSet res = st.executeQuery();
    	return res.next();
    }

    public List<Map<String, Object>> getConversationMessages(int studentId, int idcr) throws SQLException {
    	List<Map<String, Object>> messages = new ArrayList<>();
    	PreparedStatement st = this.conn.prepareStatement(
    		"SELECT m.idmess, m.idm, m.idcr, m.subject, m.content, m.sent_at, m.is_read " +
    		"FROM messages m " +
    		"INNER JOIN etudiant e ON e.idu = m.idm " +
    		"INNER JOIN club_responsables cr ON cr.idcr = m.idcr AND cr.idc = e.idc " +
    		"WHERE m.idm = ? AND m.idcr = ? ORDER BY m.sent_at ASC, m.idmess ASC"
    	);
    	st.setInt(1, studentId);
    	st.setInt(2, idcr);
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

    public void sendMessageToResponsable(int studentId, int idcr, String subject, String content) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"INSERT INTO messages (idm, idcr, subject, content, sent_at, is_read) VALUES (?,?,?,?,NOW(),?)"
    	);
    	st.setInt(1, studentId);
    	st.setInt(2, idcr);
    	st.setString(3, subject);
    	st.setString(4, content);
    	st.setInt(5, 0);
    	st.executeUpdate();
    }

    public void markResponsableMessagesAsRead(int studentId, int idcr) throws SQLException {
    	PreparedStatement st = this.conn.prepareStatement(
    		"UPDATE messages m " +
    		"INNER JOIN etudiant e ON e.idu = m.idm " +
    		"INNER JOIN club_responsables cr ON cr.idcr = m.idcr AND cr.idc = e.idc " +
    		"SET m.is_read = 3 WHERE m.idm = ? AND m.idcr = ? AND m.is_read = 2"
    	);
    	st.setInt(1, studentId);
    	st.setInt(2, idcr);
    	st.executeUpdate();
    }

    public void updateStudentProfile(int userId, String firstName, String lastName, String email, String password) throws SQLException {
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
    		st.setInt(5, userId);
    	} else {
    		st.setInt(4, userId);
    	}
    	st.executeUpdate();
    }
}
