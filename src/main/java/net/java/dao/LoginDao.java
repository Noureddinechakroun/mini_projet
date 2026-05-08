package net.java.dao;

import net.java.model.Login;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LoginDao {
	Connection conn;

    public LoginDao() throws SQLException, ClassNotFoundException {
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

    

    public boolean exist(Login log) throws SQLException {
    	String req = "SELECT * FROM users WHERE email=? AND password=?";
    	PreparedStatement st = this.conn.prepareStatement(req);
    	st.setString(1, log.getEmail());
    	st.setString(2, log.getPassword());
    	ResultSet res = st.executeQuery();
    	return res.next();
    }

    public String getUserRole(Login log) throws SQLException {
    	String req = "SELECT role FROM users WHERE email=? AND password=?";
    	PreparedStatement st = this.conn.prepareStatement(req);
    	st.setString(1, log.getEmail());
    	st.setString(2, log.getPassword());
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getString("role");
    	}
    	return null;
    }

    public int getUserId(Login log) throws SQLException {
    	String req = "SELECT idu FROM users WHERE email=? AND password=?";
    	PreparedStatement st = this.conn.prepareStatement(req);
    	st.setString(1, log.getEmail());
    	st.setString(2, log.getPassword());
    	ResultSet res = st.executeQuery();
    	if (res.next()) {
    		return res.getInt("idu");
    	}
    	return -1;
    }
}
