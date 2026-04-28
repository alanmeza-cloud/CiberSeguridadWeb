<%@ page contentType="text/html; charset=UTF-8" %>

<%
int id = Integer.parseInt(request.getParameter("id"));
%>

<html>
<head>
<title>Eliminar</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-dark text-white d-flex justify-content-center align-items-center" style="height:100vh;">

<div class="card p-4 bg-secondary">

<h4>Confirmar eliminación</h4>

<%
if(request.getParameter("error") != null){
%>
<div class="alert alert-danger">
Contraseña incorrecta
</div>
<%
}
%>

<form action="DeleteConsejoServlet" method="post">

<input type="hidden" name="id" value="<%=id%>">

<label>Contraseña:</label>
<input type="password" name="password" class="form-control mb-3" required>

<button class="btn btn-danger">Eliminar</button>

</form>

<a href="dashboard.jsp" class="btn btn-light mt-2">Cancelar</a>

</div>

</body>
</html>