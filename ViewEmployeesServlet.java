package com.vcube.controller;

import java.io.IOException;
import java.util.List;

import com.vcube.dao.Employeedao;
import com.vcube.dto.Employee;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/view")
public class ViewEmployeesServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		List<Employee> list = Employeedao.getAllEmployee();
		request.setAttribute("list", list);

		RequestDispatcher rd = request.getRequestDispatcher("view-employee.jsp");
		rd.forward(request, response);
	}
}
