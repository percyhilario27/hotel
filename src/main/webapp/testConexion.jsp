<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.ConexionBD"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prueba de Conexión</title>
</head>
<body>
    <h1>Estado de la base de datos</h1>
    <%
        try {
            Connection con = ConexionBD.getInstance().getConexion();
            if (con != null) {
                out.println("<p style='color: green; font-weight: bold;'>¡Conexión a Azure exitosa!</p>");
            } else {
                out.println("<p style='color: red; font-weight: bold;'>Error: La conexión devolvió null.</p>");
            }
        } catch (Exception e) {
            out.println("<p style='color: red;'>Excepción de Java: " + e.getMessage() + "</p>");
        }
    %>
</body>
</html>