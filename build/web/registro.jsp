<!DOCTYPE html>
<html>
<head>
<title>Registro</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
<div class="card p-4 shadow">

<h3>Registro de Usuario</h3>

<form action="RegistroServlet" method="post">

<input class="form-control mb-2" name="nombre" placeholder="Nombre" required>

<input class="form-control mb-2" type="number" name="edad" placeholder="Edad" required>

<input class="form-control mb-2" name="correo" placeholder="Correo" required>

<input class="form-control mb-2" type="password" name="password" placeholder="Contraseña" required>

<button class="btn btn-success">Registrarse</button>

</form>

<a href="login.jsp">Volver al login</a>

</div>
</div>

</body>
</html>