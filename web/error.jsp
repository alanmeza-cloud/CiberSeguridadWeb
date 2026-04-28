<%@ page contentType="text/html; charset=UTF-8" %>

<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-dark text-white d-flex justify-content-center align-items-center" style="height:100vh;">

<div class="text-center">

<h1 class="text-danger">🛡️ WAF BLOQUEÓ LA SOLICITUD</h1>

<p><%= request.getParameter("msg") %></p>

<a href="dashboard.jsp" class="btn btn-primary">Volver</a>

</div>

</body>
</html>