package controlador;

import dao.HabitacionDAO;
import modelo.Habitacion;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "HabitacionServlet", urlPatterns = {"/HabitacionServlet"})
public class HabitacionServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String fechaInicio = request.getParameter("fechaInicio");
        String fechaFin = request.getParameter("fechaFin");

        // 1. Instanciamos el DAO y obtenemos la lista de la nube
        HabitacionDAO dao = new HabitacionDAO();
        List<Habitacion> listaHabitaciones = dao.listarDisponibles();
        
        // 2. Enviamos la lista a la vista (dashboardUsuario.jsp)
        request.setAttribute("lista", listaHabitaciones);
        request.setAttribute("fechaInicio", fechaInicio);
        request.setAttribute("fechaFin", fechaFin);

        request.getRequestDispatcher("dashboardUsuario.jsp").forward(request, response);
    }
}
