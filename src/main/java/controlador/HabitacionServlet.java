package controlador;

import dao.HabitacionDAO;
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
        
        // 1. Instanciamos el DAO y obtenemos la lista de la nube
        HabitacionDAO dao = new HabitacionDAO();
        List<String> listaHabitaciones = dao.listarDisponibles();
        
        // 2. Enviamos la lista a la vista (dashboard.jsp)
        request.setAttribute("lista", listaHabitaciones);
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}