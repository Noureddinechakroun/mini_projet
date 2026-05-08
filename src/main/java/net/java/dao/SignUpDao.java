package net.java.dao;

import net.java.model.Clubs;
import net.java.model.SignUp;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SignUpDao {
    Connection conn;

    public SignUpDao() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        this.conn = DriverManager.getConnection(
        	    "jdbc:mysql://localhost:3306/projet?serverTimezone=UTC",
        	    "root",
        	    ""
        	);
    }

    public void lostConnection() throws SQLException {
        this.conn.close();
    }

    public boolean addUser(SignUp su) throws SQLException {
        String req = "INSERT INTO users (first_name, last_name, email, password, role) VALUES (?,?,?,?,?)";
        PreparedStatement st = this.conn.prepareStatement(req);
        st.setString(1, su.getFirstname());
        st.setString(2, su.getLastname());
        st.setString(3, su.getEmail());
        st.setString(4, su.getPassword());
        st.setString(5, su.getRole());
        return st.executeUpdate() > 0;
    }

    public boolean userExist(SignUp su) throws SQLException {
        String req = "SELECT 1 FROM users WHERE email=?";
        PreparedStatement st = this.conn.prepareStatement(req);
        st.setString(1, su.getEmail());
        ResultSet res = st.executeQuery();
        return res.next();
    }

    public int getIdUser(SignUp su) throws SQLException {
        String req = "SELECT idu FROM users WHERE email=?";
        PreparedStatement st = this.conn.prepareStatement(req);
        st.setString(1, su.getEmail());
        ResultSet res = st.executeQuery();
        if (res.next()) {
        	return res.getInt("idu");
        }
        return -1;
    }

    public int getIdClub(Clubs cu) throws SQLException {
        String req = "SELECT idc FROM clubs WHERE name=?";
        PreparedStatement st = this.conn.prepareStatement(req);
        st.setString(1, cu.getName());
        ResultSet res = st.executeQuery();
        if (res.next()) {
        	return res.getInt("idc");
        }
        return -1;
    }

    public boolean addUserToClub(SignUp su, int idclub) throws SQLException {
    	if (idclub <= 0) {
    		return false;
    	}

    	String tableName = null;
    	if ("ETUDIANT".equals(su.getRole())) {
    		tableName = "etudiant";
    	} else if ("RESPONSABLE".equals(su.getRole())) {
    		tableName = "club_responsables";
    	}

    	if (tableName == null) {
    		return false;
    	}

    	String req = "INSERT INTO " + tableName + " (idu, idc) VALUES (?, ?)";
    	PreparedStatement st = this.conn.prepareStatement(req);
    	st.setInt(1, getIdUser(su));
    	st.setInt(2, idclub);
    	return st.executeUpdate() > 0;
    }

    public List<String> getClubNames() throws SQLException {
        List<String> names = new ArrayList<>();
        String req = "SELECT name FROM clubs";
        PreparedStatement st = this.conn.prepareStatement(req);
        ResultSet res = st.executeQuery();
        while (res.next()) {
            names.add(res.getString("name"));
        }
        return names;
    }
}
