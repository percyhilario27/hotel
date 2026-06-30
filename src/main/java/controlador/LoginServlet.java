package controlador;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import modelo.Usuario;
import dao.UsuarioDAO;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Obtener parámetros
String email = request.getParameter("email");
String password = request.getParameter("password");

// Limpiar espacios
email = email == null ? "" : email.trim();
password = password == null ? "" : password.trim();

// Validar campos
if(email.isEmpty() || password.isEmpty()){
    response.sendRedirect("index.jsp?error=campos");
    return;
}

// Validar formato email
if(!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")){
    response.sendRedirect("index.jsp?error=email");
    return;
}
}}