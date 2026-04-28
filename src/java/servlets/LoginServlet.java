package servlets;

import config.Conexion;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class LoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{
String correo = request.getParameter("correo");
String pass = request.getParameter("password");

Connection con = Conexion.conectar();

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM usuarios WHERE correo=? AND password=?"
);

ps.setString(1, correo);
ps.setString(2, pass);

ResultSet rs = ps.executeQuery();

if(rs.next()){
HttpSession s = request.getSession();
s.setAttribute("idUsuario", rs.getInt("id"));
s.setAttribute("nombre", rs.getString("nombre"));

response.sendRedirect("dashboard.jsp");
}else{
response.getWriter().write("❌ Datos incorrectos");
}

}catch(Exception e){
e.printStackTrace();
response.getWriter().write("Error: "+e.getMessage());
}
}
}