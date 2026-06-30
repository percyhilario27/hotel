package dao;

import modelo.ConexionBD;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HabitacionDAO {
    public List<String> listarDisponibles() {
        List<String> habitaciones = new ArrayList<>();
        String sql = "SELECT nro_hab, tipo, precio_noche FROM habitaciones WHERE estado = 'Disponible'";
        
        try (Connection con = ConexionBD.getInstance().getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                habitaciones.add("Hab. " + rs.getInt("nro_hab") + " - " + rs.getString("tipo") + " (S/" + rs.getDouble("precio_noche") + ")");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return habitaciones;
    }
}