package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.Employeedao;
import com.vcube.dto.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add")
public class AddEmployeeServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String empname = request.getParameter("empname");
		String empmail = request.getParameter("empmail");
		String empdis = request.getParameter("empdis");
		double empsal = Double.parseDouble(request.getParameter("empsal"));

		Employee e = new Employee();
		e.setempName(empname);
		e.setempMail(empmail);
		e.setempDis(empdis);
		e.setempSal(empsal);

		int status = new Employeedao().insertEmployee(e);

		if (status > 0) {
			response.sendRedirect("view");
		} else {
			response.getWriter().println("<h3>Error: Unable to add employee.</h3>");
		}
	}
}
