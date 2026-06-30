package controlador;

import modelo.ConexionBD;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateReservaServlet")
public class UpdateReservaServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idReserva = request.getParameter("id");
        String nuevoEstado = request.getParameter("estado");
        
        String sql = "UPDATE reservas SET estado = ? WHERE id_reserva = ?";
        
        try (Connection con = ConexionBD.getInstance().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, nuevoEstado);
            ps.setString(2, idReserva);
            ps.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        response.sendRedirect("adminDashboard.jsp");
    }
}