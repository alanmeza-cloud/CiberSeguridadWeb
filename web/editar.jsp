<%@ page import="java.sql.*,config.Conexion"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

Connection con = Conexion.conectar();

PreparedStatement ps = con.prepareStatement("SELECT * FROM consejos WHERE id=?");
ps.setInt(1,id);

ResultSet rs = ps.executeQuery();
rs.next();
%>

<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<div class="container mt-5">

<h2>Editar Consejo</h2>

<form action="UpdateConsejoServlet" method="post">

<input type="hidden" name="id" value="<%=id%>">

<input class="form-control mb-2" name="titulo" value="<%=rs.getString("titulo")%>">

<textarea class="form-control mb-2" name="descripcion"><%=rs.getString("descripcion")%></textarea>

<button class="btn btn-warning">Actualizar</button>

</form>

</div>

</body>
</html>