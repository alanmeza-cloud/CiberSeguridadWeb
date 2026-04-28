package servlets;

import config.Conexion;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class ConsejoServlet2 extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{
    // Obtener sesión
    HttpSession s = request.getSession();
    
    // Validar sesión
    if(s.getAttribute("idUsuario") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int idUsuario = (int) s.getAttribute("idUsuario");

    // Conexión
    Connection con = Conexion.conectar();

    // Datos del formulario
    String titulo = request.getParameter("titulo");
    String descripcion = request.getParameter("descripcion");
    String nivelStr = request.getParameter("nivel");

    // Validación
    if(titulo.isEmpty() || descripcion.isEmpty() || nivelStr.isEmpty()){
        response.getWriter().write(" Todos los campos son obligatorios");
        return;
    }

    int nivel = Integer.parseInt(nivelStr);

    // Insert
    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO consejos(titulo,descripcion,id_usuario,id_nivel) VALUES(?,?,?,?)"
    );

    ps.setString(1, titulo);
    ps.setString(2, descripcion);
    ps.setInt(3, idUsuario);
    ps.setInt(4, nivel);

    ps.executeUpdate();

    // Redirigir
    response.sendRedirect("dashboard.jsp");

}catch(Exception e){
    e.printStackTrace();
    response.getWriter().write("Error: " + e.getMessage());
}
}
}