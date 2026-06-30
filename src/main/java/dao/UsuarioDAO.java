package dao;

import modelo.ConexionBD;
import modelo.Usuario;
import java.sql.*;

public class UsuarioDAO {
    public Usuario validar(String email, String password) {
        Usuario user = null;
        String sql = "SELECT * FROM usuarios WHERE email = ? AND password = ?";
        
        try (Connection con = ConexionBD.getInstance().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                user = new Usuario();
                user.setIdUsuario(rs.getInt("id_usuario"));
                user.setEmail(rs.getString("email"));
                user.setRol(rs.getString("rol"));
            }
        } catch (SQLException e) {
            System.out.println("Error en DAO: " + e.getMessage());
        }
        return user;
    }
}