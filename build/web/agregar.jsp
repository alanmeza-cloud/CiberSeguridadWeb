<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

<h2>Agregar Consejo</h2>

<form action="ConsejoServlet2" method="post">

<input class="form-control mb-3" name="titulo" placeholder="Título" required>

<textarea class="form-control mb-3" name="descripcion" placeholder="Descripción" required></textarea>

<select class="form-control mb-3" name="nivel" required>
<option value="">Selecciona nivel</option>
<option value="1">Básico</option>
<option value="2">Medio</option>
<option value="3">Avanzado</option>
</select>

<button class="btn btn-success">Guardar</button>

</form>

<a href="dashboard.jsp" class="btn btn-secondary mt-3">Volver</a>

</div>

</body>
</html>