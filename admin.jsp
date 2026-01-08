<%@page import="java.util.*"%>
<%
String validUser = "admin";
String validPass = "admin123";
String username = request.getParameter("username");
String password = request.getParameter("password");
String error = "";
if (username != null && password != null) {
	if (username.equals(validUser) && password.equals(validPass)) {
		response.sendRedirect("index.html");
		return;
	} else {
		error = "Invalid Admin Username or Password!";
	}
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<style>
body {
	background:
		url("https://images.pexels.com/photos/3183186/pexels-photo-3183186.jpeg")
		no-repeat center center fixed;
	background-size: cover;
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.login-box {
	width: 480px; /* increased width */
	padding: 40px; /* increased height slightly */
	background: rgba(255, 255, 255, 0.92);
	border-radius: 12px;
	box-shadow: 0 0 12px rgba(0, 0, 0, 0.4);
}
</style>

</head>
<body>
	<div class="login-box">
		<h3 class="text-center mb-3 text-primary">Admin Login</h3>
		<form action="admin.jsp" method="post">
			<div class="form-group">
				<label>Username</label> <input type="text" name="username"
					class="form-control" required
					value="<%=(username != null) ? username : ""%>">
			</div>
			<div class="form-group">
				<label>Password</label> <input type="password" name="password"
					class="form-control" required>
			</div>
			<%
			if (!error.equals("")) {
			%>
			<p class="text-danger text-center"><%=error%></p>
			<%
			}
			%>
			<div class="text-center">
				<button type="submit" class="btn btn-primary px-4">Login</button>
			</div>
		</form>
	</div>
</body>
</html>