<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Employee</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

<style>
body {
	margin: 0;
	padding: 0;
	font-family: 'Poppins', sans-serif;
	background:
		url('https://images.pexels.com/photos/3184662/pexels-photo-3184662.jpeg')
		no-repeat center center/cover;
	height: 100vh;
	backdrop-filter: blur(4px);
	display: flex;
	justify-content: center;
	align-items: center;
}

.overlay {
	position: absolute;
	top: 0;
	left: 0;
	height: 100%;
	width: 100%;
	background: rgba(0, 0, 0, 0.55);
	z-index: 1;
}

.card-container {
	z-index: 2;
	width: 450px;
	background: rgba(255, 255, 255, 0.92);
	padding: 25px;
	border-radius: 15px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.4);
	animation: fadeIn 1s ease-in-out;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(-25px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.card-header h3 {
	font-weight: 600;
}

input.form-control {
	border-radius: 8px;
	height: 45px;
	font-size: 15px;
}

button, a.btn {
	border-radius: 8px;
	font-size: 16px;
	font-weight: 600;
	padding: 10px;
}
</style>
</head>

<body>

	<div class="overlay"></div>

	<div class="card-container">

		<div
			class="card-header bg-success text-white text-center rounded mb-3 p-3">
			<h3>Add Employee</h3>
		</div>

		<div class="card-body">

			<form action="add" method="post">

				<div class="form-group">
					<label><b>Employee Name</b></label> <input type="text"
						name="empname" class="form-control" required>
				</div>

				<div class="form-group">
					<label><b>Email</b></label> <input type="text" name="empmail"
						class="form-control" required>
				</div>

				<div class="form-group">
					<label><b>Designation</b></label> <input type="text" name="empdis"
						class="form-control" required>
				</div>

				<div class="form-group">
					<label><b>Salary</b></label> <input type="text" name="empsal"
						class="form-control" required>
				</div>

				<div class="text-center mt-4">
					<button type="submit" class="btn btn-success px-4">Save</button>
					<a href="index.html" class="btn btn-secondary px-4 ml-2">Cancel</a>
				</div>

			</form>

		</div>
	</div>

</body>
</html>
