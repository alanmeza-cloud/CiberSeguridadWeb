package servlets;

import config.Conexion;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class DeleteConsejoServlet extends HttpServlet {

@Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{
Connection con = Conexion.conectar();

HttpSession s = request.getSession();
Integer idUsuario = (Integer) s.getAttribute("idUsuario");

if(idUsuario == null){
    response.sendRedirect("login.jsp");
    return;
}

int id = Integer.parseInt(request.getParameter("id"));
String pass = request.getParameter("password");

// 🔐 validar contraseña
PreparedStatement validar = con.prepareStatement(
"SELECT * FROM usuarios WHERE id=? AND password=?"
);

validar.setInt(1,idUsuario);
validar.setString(2,pass);

ResultSet rs = validar.executeQuery();

if(rs.next()){

    PreparedStatement ps = con.prepareStatement(
    "DELETE FROM consejos WHERE id=? AND id_usuario=?"
    );

    ps.setInt(1,id);
    ps.setInt(2,idUsuario);
    ps.executeUpdate();

    response.sendRedirect("dashboard.jsp");

}else{
    response.sendRedirect("confirmarEliminar.jsp?id="+id+"&error=1");
}

}catch(Exception e){
e.printStackTrace();
}
}

@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

// 🔥 evita error 405 si alguien entra por GET
response.sendRedirect("dashboard.jsp");

}

}