<%@ page import="java.util.*,com.vcube.dto.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

<style>
body {
	background:
		url("https://images.pexels.com/photos/3183186/pexels-photo-3183186.jpeg")
		no-repeat center center fixed;
	background-size: cover;
	margin: 0;
	padding: 0;
}

.table-container {
	background: rgba(255, 255, 255, 0.90);
	padding: 20px;
	border-radius: 10px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.3);
	margin-top: 50px;
}

.logout-btn {
	position: absolute;
	top: 20px;
	right: 20px;
}
</style>

</head>

<body>

	<!-- 🔵 Back Button -->
	<a href="index.html" class="btn btn-primary"
		style="position: absolute; top: 20px; left: 20px; font-weight: bold;">
		← Back </a>

	<!-- Logout Button -->
	<a href="admin.jsp" class="btn btn-danger logout-btn">Logout</a>

	<div class="container table-container">
		<div class="card shadow">
			<div class="card-header bg-info text-white text-center">
				<h3>Employees List</h3>
			</div>

			<div class="card-body">
				<table class="table table-bordered table-hover text-center">
					<thead class="thead-dark">
						<tr>
							<th>ID</th>
							<th>Name</th>
							<th>Email</th>
							<th>Designation</th>
							<th>Salary</th>
							<th>Actions</th>
						</tr>
					</thead>

					<tbody>
						<%
						List<Employee> list = (List<Employee>) request.getAttribute("list");
						if (list != null && !list.isEmpty()) {
							for (Employee e : list) {
						%>

						<tr>
							<td><%=e.getempId()%></td>
							<td><%=e.getempName()%></td>
							<td><%=e.getempMail()%></td>
							<td><%=e.getempDis()%></td>
							<td><%=e.getempSal()%></td>
							<td><a href="edit-employee.jsp?empid=<%=e.getempId()%>"
								class="btn btn-warning btn-sm">Edit</a> <a
								href="delete?empid=<%=e.getempId()%>"
								class="btn btn-danger btn-sm">Delete</a></td>
						</tr>

						<%
						}
						} else {
						%>

						<tr>
							<td colspan="6">No Employees Found</td>
						</tr>

						<%
						}
						%>
					</tbody>
				</table>
			</div>

			<div class="card-footer text-center">
				<a href="add-employee.jsp" class="btn btn-success">Add Employee</a>
			</div>

		</div>
	</div>

</body>
</html>
