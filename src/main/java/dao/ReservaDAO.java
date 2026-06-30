package dao;

import modelo.ConexionBD;
import java.sql.*;

public class ReservaDAO {
    public boolean insertarReserva(int idUsuario, int nroHab, String fechaInicio, String fechaFin) {
        String sql = "INSERT INTO reservas (id_usuario, nro_hab, fecha_inicio, fecha_fin, estado) VALUES (?, ?, ?, ?, 'Pendiente')";
        
        try (Connection con = ConexionBD.getInstance().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, idUsuario);
            ps.setInt(2, nroHab);
            ps.setString(3, fechaInicio);
            ps.setString(4, fechaFin);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}