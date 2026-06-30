package controlador;

import dao.ReservaDAO;
import modelo.Usuario;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/ReservaServlet")
public class ReservaServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Usuario user = (Usuario) session.getAttribute("usuario");
        
        if (user != null) {
            int nroHab = Integer.parseInt(request.getParameter("nroHab"));
            String fInicio = request.getParameter("fechaInicio");
            String fFin = request.getParameter("fechaFin");
            
            ReservaDAO dao = new ReservaDAO();
            if (dao.insertarReserva(user.getIdUsuario(), nroHab, fInicio, fFin)) {
                String encodedInicio = URLEncoder.encode(fInicio != null ? fInicio : "", StandardCharsets.UTF_8.toString());
                String encodedFin = URLEncoder.encode(fFin != null ? fFin : "", StandardCharsets.UTF_8.toString());
                response.sendRedirect("HabitacionServlet?fechaInicio=" + encodedInicio + "&fechaFin=" + encodedFin + "&reserva=ok");
            } else {
                response.sendRedirect("HabitacionServlet?error=reserva");
            }
        } else {
            response.sendRedirect("index.jsp");
        }
    }
}
