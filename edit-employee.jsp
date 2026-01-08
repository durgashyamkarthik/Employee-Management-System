<%@ page import="com.vcube.dao.*,com.vcube.dto.*"%>
<%
int empid = Integer.parseInt(request.getParameter("empid"));
Employee e = Employeedao.getById(empid);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

<style>
body {
	margin: 0;
	padding: 0;
	background-size: cover;
	background-position: center;
	animation: changeBG 12s infinite ease-in-out;
}

@
keyframes changeBG { 0% {
	background-image:
		url('https://images.pexels.com/photos/3184465/pexels-photo-3184465.jpeg');
}

25




%
{
background-image




:




url


(


'
https


:
//


images


.pexels


.com
/


photos
/


1181406
/


pexels-photo-1181406


.jpeg


'
)




;
}
50




%
{
background-image




:




url


(


'
https


:
//


images


.pexels


.com
/


photos
/


3183197
/


pexels-photo-3183197


.jpeg


'
)




;
}
75




%
{
background-image




:




url


(


'
https


:
//


images


.pexels


.com
/


photos
/


3184325
/


pexels-photo-3184325


.jpeg


'
)




;
}
100




%
{
background-image




:




url


(


'
https


:
//


images


.pexels


.com
/


photos
/


3184465
/


pexels-photo-3184465


.jpeg


'
)




;
}
}
.card {
	background: rgba(255, 255, 255, 0.92);
	border-radius: 15px;
}
</style>

</head>
<body>

	<!-- 🔵 BACK BUTTON -->
	<a href="view" class="btn btn-primary"
		style="position: absolute; top: 20px; left: 20px; font-weight: bold;">
		← Back </a>

	<div class="container mt-5">
		<div class="card shadow-lg">

			<div class="card-header bg-primary text-white text-center">
				<h3>Edit Employee</h3>
			</div>

			<div class="card-body">

				<form action="edit" method="post">

					<input type="hidden" name="empid" value="<%=e.getempId()%>">

					<div class="form-group">
						<label>Employee Name</label> <input type="text" name="empname"
							class="form-control" value="<%=e.getempName()%>" required>
					</div>

					<div class="form-group">
						<label>Email</label> <input type="text" name="empmail"
							class="form-control" value="<%=e.getempMail()%>" required>
					</div>

					<div class="form-group">
						<label>Designation</label> <input type="text" name="empdis"
							class="form-control" value="<%=e.getempDis()%>" required>
					</div>

					<div class="form-group">
						<label>Salary</label> <input type="text" name="empsal"
							class="form-control" value="<%=e.getempSal()%>" required>
					</div>

					<div class="text-center">
						<button type="submit" class="btn btn-primary px-4">Update</button>
						<a href="view" class="btn btn-secondary px-4">Cancel</a>
					</div>

				</form>

			</div>

		</div>
	</div>

</body>
</html>
