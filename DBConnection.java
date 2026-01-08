package com.vcube.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
	 public static Connection getCon() {
	        Connection con = null;
	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            con = DriverManager.getConnection(
	                "jdbc:mysql://localhost:3306/B565", 
	                "root", 
	                "21ME1A0565"
	            );
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return con;
	    }
	}
