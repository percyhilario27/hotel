package controlador;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/*") // Filtra todas las peticiones del sitio
public class AuthFilter implements Filter {

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        
        String url = req.getRequestURI();
        boolean esLogin = url.endsWith("index.jsp") || url.endsWith("LoginServlet") || url.endsWith(".css") || url.endsWith(".png");

        if (session != null && session.getAttribute("usuario") != null || esLogin) {
            chain.doFilter(request, response); // Deja pasar
        } else {
            res.sendRedirect("index.jsp"); // Bloquea y envía al login
        }
    }
}