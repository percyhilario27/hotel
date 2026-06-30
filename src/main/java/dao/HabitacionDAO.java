package dao;

import modelo.ConexionBD;
import modelo.Habitacion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HabitacionDAO {
    public List<Habitacion> listarDisponibles() {
        List<Habitacion> habitaciones = new ArrayList<>();
        String sql = "SELECT nro_hab, tipo, precio_noche FROM habitaciones WHERE estado = 'Disponible'";
        
        try (Connection con = ConexionBD.getInstance().getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Habitacion hab = new Habitacion(
                    rs.getInt("nro_hab"),
                    rs.getString("tipo"),
                    rs.getDouble("precio_noche")
                );
                habitaciones.add(hab);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return habitaciones;
    }
}
