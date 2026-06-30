<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Cliente</title>
</head>
<body>
    <%
        Usuario user = (Usuario) session.getAttribute("usuario");
        if (user == null) {
            response.sendRedirect("index.jsp"); // Si no hay sesión, regresa al login
        } else {
    %>
        <h1>Bienvenido, <%= user.getEmail() %></h1>
        <p>Tu rol es: <%= user.getRol() %></p>
        <a href="LogoutServlet">Cerrar sesión</a>
    <% } %>
</body>
</html>