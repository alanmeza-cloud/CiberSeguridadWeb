<%@ page import="java.sql.*,config.Conexion"%>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
Integer miId = (Integer) session.getAttribute("idUsuario");

if(miId == null){
    response.sendRedirect("login.jsp");
    return;
}

Connection con = Conexion.conectar();
Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT c.*,u.nombre,n.nivel FROM consejos c " +
"JOIN usuarios u ON c.id_usuario=u.id " +
"JOIN niveles n ON c.id_nivel=n.id"
);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background:#0f172a;
    color:white;
    margin:0;
}

/* SIDEBAR */
.sidebar{
    width:220px;
    height:100vh;
    position:fixed;
    background:#020617;
    padding:20px;
}

.sidebar h3{
    color:#38bdf8;
}

.sidebar a{
    display:block;
    color:#cbd5f5;
    padding:10px;
    text-decoration:none;
    border-radius:8px;
    transition:0.3s;
}

.sidebar a:hover{
    background:#1e293b;
    transform:translateX(5px);
}

/* HEADER */
.header{
    margin-left:220px;
    padding:15px;
    background:#020617;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

/* CONTENT */
.content{
    margin-left:220px;
    padding:20px;
}

/* CARD */
.card-custom{
    background:#1e293b;
    padding:20px;
    border-radius:15px;
}

/* TABLE */
.table{
    color:white;
}

.table tr:hover{
    background:#334155;
}

/* BUTTONS */
.btn:hover{
    transform:scale(1.05);
    transition:0.2s;
}
</style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
<h3>🔐 CyberApp</h3>
<hr>

<a href="dashboard.jsp">🏠 Inicio</a>
<a href="agregar.jsp">➕ Agregar consejo</a>
<a href="CerrarSesionServlet">🚪 Cerrar sesión</a>

</div>

<!-- HEADER -->
<div class="header">
<h4>Dashboard</h4>
<span>👤 <%=session.getAttribute("nombre")%></span>
</div>

<!-- CONTENT -->
<div class="content">

<div class="card-custom">

<h4>📋 Consejos de Ciberseguridad</h4>

<table class="table table-dark mt-3">

<tr>
<th>Título</th>
<th>Descripción</th>
<th>Autor</th>
<th>Nivel</th>
<th>Acciones</th>
</tr>

<% while(rs.next()){ %>

<tr>
<td><%=rs.getString("titulo")%></td>
<td><%=rs.getString("descripcion")%></td>
<td><%=rs.getString("nombre")%></td>
<td><%=rs.getString("nivel")%></td>

<td>

<% if(miId == rs.getInt("id_usuario")){ %>

<a href="editar.jsp?id=<%=rs.getInt("id")%>" class="btn btn-warning btn-sm">✏️</a>

<a href="confirmarEliminar.jsp?id=<%=rs.getInt("id")%>" class="btn btn-danger btn-sm">🗑️</a>

<% } else { %>

🔒

<% } %>

</td>

</tr>

<% } %>

</table>

</div>

</div>

</body>
</html>