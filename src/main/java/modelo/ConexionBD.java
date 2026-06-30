package modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionBD {
    
    // 1. Instancia única (Singleton)
    private static ConexionBD instancia;
    private Connection conexion;

    // 2. Credenciales de Azure
    private String url = "jdbc:mysql://hotel-collacocha-db.mysql.database.azure.com:3306/hotel_reservas";
    private String usuario = "adminhotel";
    private String password = "Wiener2025#"; 

    // 3. Constructor privado
    private ConexionBD() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conexion = DriverManager.getConnection(url, usuario, password);
            System.out.println("¡Conexión a Azure exitosa!");
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("Error de conexión: " + e.getMessage());
        }
    }

    // 4. Método para obtener la instancia
    public static ConexionBD getInstance() {
        if (instancia == null) {
            instancia = new ConexionBD();
        }
        return instancia;
    }

    // 5. Método para usar la conexión
    public Connection getConexion() {
        return conexion;
    }
}