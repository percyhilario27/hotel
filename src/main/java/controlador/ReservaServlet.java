package controlador;

import dao.ReservaDAO;
import modelo.Usuario;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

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
                response.sendRedirect("dashboard.jsp?reserva=ok");
            } else {
                response.sendRedirect("dashboard.jsp?error=reserva");
            }
        } else {
            response.sendRedirect("index.jsp");
        }
    }
}