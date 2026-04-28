package servlets;

import config.Conexion;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class UpdateConsejoServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{
Connection con = Conexion.conectar();

HttpSession s = request.getSession();
int idUsuario = (int) s.getAttribute("idUsuario");

int id = Integer.parseInt(request.getParameter("id"));
String titulo = request.getParameter("titulo");
String descripcion = request.getParameter("descripcion");

PreparedStatement ps = con.prepareStatement(
"UPDATE consejos SET titulo=?, descripcion=? WHERE id=? AND id_usuario=?"
);

ps.setString(1,titulo);
ps.setString(2,descripcion);
ps.setInt(3,id);
ps.setInt(4,idUsuario);

ps.executeUpdate();

response.sendRedirect("dashboard.jsp");

}catch(Exception e){
e.printStackTrace();
}
}
}