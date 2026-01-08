package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.Employeedao;
import com.vcube.dto.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class EditEmployeeServlet
 */
@WebServlet("/edit")
public class EditEmployeeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public EditEmployeeServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int empid = Integer.parseInt(request.getParameter("empid"));
		String empname = request.getParameter("empname");
		String empmail = request.getParameter("empmail");
		String empdis = request.getParameter("empdis");
		double empsal = Double.parseDouble(request.getParameter("empsal"));

		Employee s = new Employee(empid, empname, empmail, empdis, empsal);
		int status = Employeedao.updateEmployee(s);

		if (status > 0) {
			response.sendRedirect("view");
		} else {
			response.getWriter().println("<h3>Error: Unable to update employee.</h3>");
		}
	}

}
