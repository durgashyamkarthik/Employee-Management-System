package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.dto.Employee;

public class Employeedao {

	public int insertEmployee(Employee e) {
		int status = 0;
		try {
			Connection con = DBConnection.getCon();
			PreparedStatement pst = con
					.prepareStatement("INSERT INTO employee(empname, empmail, empdis, empsal) VALUES (?, ?, ?, ?)");

			pst.setString(1, e.getempName());
			pst.setString(2, e.getempMail());
			pst.setString(3, e.getempDis());
			pst.setDouble(4, e.getempSal());

			status = pst.executeUpdate();

		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return status;
	}

	public static List<Employee> getAllEmployee() {
		List<Employee> list = new ArrayList<>();
		try {
			Connection con = DBConnection.getCon();
			PreparedStatement pst = con.prepareStatement("SELECT * FROM employee");
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				Employee e = new Employee();
				e.setempId(rs.getInt(1));
				e.setempName(rs.getString(2));
				e.setempMail(rs.getString(3));
				e.setempDis(rs.getString(4));
				e.setempSal(rs.getDouble(5));
				list.add(e);
			}
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return list;
	}

	public static Employee getById(int empid) {
		Employee e = new Employee();
		try {
			Connection con = DBConnection.getCon();
			PreparedStatement pst = con.prepareStatement("SELECT * FROM employee WHERE empid=?");
			pst.setInt(1, empid);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				e.setempId(rs.getInt(1));
				e.setempName(rs.getString(2));
				e.setempMail(rs.getString(3));
				e.setempDis(rs.getString(4));
				e.setempSal(rs.getDouble(5));
			}
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return e;
	}

	public static int updateEmployee(Employee e) {
		int status = 0;
		try {
			Connection con = DBConnection.getCon();
			PreparedStatement pst = con
					.prepareStatement("UPDATE employee SET empname=?, empmail=?, empdis=?, empsal=? WHERE empid=?");

			pst.setString(1, e.getempName());
			pst.setString(2, e.getempMail());
			pst.setString(3, e.getempDis());
			pst.setDouble(4, e.getempSal());
			pst.setInt(5, e.getempId());

			status = pst.executeUpdate();

		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return status;
	}

	public static int delete(int empid) {
		int status = 0;
		try {
			Connection con = DBConnection.getCon();
			PreparedStatement pst = con.prepareStatement("DELETE FROM employee WHERE empid=?");
			pst.setInt(1, empid);
			status = pst.executeUpdate();
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return status;
	}
}
