package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.Employeedao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/delete")
public class DeleteEmployeeServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int empid = Integer.parseInt(request.getParameter("empid"));

		int status = new Employeedao().delete(empid);

		if (status > 0) {
			response.sendRedirect("view");
		} else {
			response.getWriter().println("<h3>Error: Unable to delete employee.</h3>");
		}
	}
}
