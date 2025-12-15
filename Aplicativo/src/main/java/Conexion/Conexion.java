package Conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL = "jdbc:mysql://localhost:3306/tesisDB?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root"; // tu usuario de MySQL
    private static final String PASS = ""; // tu contraseña de MySQL

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
