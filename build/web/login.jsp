<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-dark">

<div class="container d-flex justify-content-center align-items-center vh-100">
<div class="card p-4 shadow" style="width:350px">

<h3 class="text-center">? Iniciar Sesión</h3>

<form action="LoginServlet" method="post">
<input class="form-control mb-3" name="correo" placeholder="Correo" required>
<input class="form-control mb-3" type="password" name="password" placeholder="Contraseña" required>

<button class="btn btn-primary w-100">Entrar</button>
</form>

<div class="text-center mt-3">
<a href="registro.jsp">Crear cuenta</a>
</div>

</div>
</div>

</body>
</html>