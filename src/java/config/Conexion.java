package config;
import java.sql.*;

public class Conexion {
    public static Connection conectar(){
        try{
            Class.forName("com.mysql.jdbc.Driver"); // ✔ para tu versión
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/ciberseguridad",
                "root",""
            );
        }catch(Exception e){
            System.out.println("Error conexion: "+e);
            return null;
        }
    }
}