package servlets;

import config.Conexion;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class RegistroServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{
Connection con = Conexion.conectar();

String nombre = request.getParameter("nombre");
String edadStr = request.getParameter("edad");
String correo = request.getParameter("correo");
String password = request.getParameter("password");

// Validación básica
if(nombre.isEmpty() || edadStr.isEmpty() || correo.isEmpty() || password.isEmpty()){
    response.getWriter().write("⚠️ Todos los campos son obligatorios");
    return;
}

int edad = Integer.parseInt(edadStr);

PreparedStatement ps = con.prepareStatement(
"INSERT INTO usuarios(nombre,edad,correo,password) VALUES(?,?,?,?)"
);

ps.setString(1, nombre);
ps.setInt(2, edad);
ps.setString(3, correo);
ps.setString(4, password);

int r = ps.executeUpdate();

if(r > 0){
    response.sendRedirect("login.jsp");
}else{
    response.getWriter().write("❌ No se pudo registrar");
}

}catch(Exception e){
    e.printStackTrace();
    response.getWriter().write("Error: " + e.getMessage());
}
}
}