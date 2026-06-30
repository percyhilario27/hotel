<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, modelo.ConexionBD"%>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Administrativo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <h2 class="mb-4">Panel de Control Inteligente</h2>

        <div class="row mb-4">
            <div class="col-md-4">
                <div class="card bg-primary text-white p-3 shadow">
                    <h5>Total Reservas</h5>
                    <%
                        int total = 0;
                        try (Connection c = ConexionBD.getInstance().getConexion();
                             Statement st = c.createStatement();
                             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM reservas")) {
                            if(rs.next()) total = rs.getInt(1);
                        } catch(Exception e) { total = 0; }
                    %>
                    <h2><%= total %></h2>
                </div>
            </div>
        </div>

        <div class="card shadow-sm p-3">
            <table class="table table-hover">
                <thead class="table-dark">
                    <tr><th>ID</th><th>Habitación</th><th>Cliente</th><th>Estado</th><th>Acciones</th></tr>
                </thead>
                <tbody>
                    <%
                        try (Connection con = ConexionBD.getInstance().getConexion();
                             Statement st = con.createStatement();
                             ResultSet rs = st.executeQuery("SELECT * FROM reservas")) {
                            while(rs.next()){
                    %>
                    <tr>
                        <td><%= rs.getInt("id_reserva") %></td>
                        <td><%= rs.getInt("nro_hab") %></td>
                        <td><%= rs.getInt("id_usuario") %></td>
                        <td><%= rs.getString("estado") %></td>
                        <td>
                            <a href="UpdateReservaServlet?id=<%= rs.getInt("id_reserva") %>&estado=Confirmada" class="btn btn-sm btn-success">Aprobar</a>
                            <a href="UpdateReservaServlet?id=<%= rs.getInt("id_reserva") %>&estado=Rechazada" class="btn btn-sm btn-danger">Rechazar</a>
                        </td>
                    </tr>
                    <%      }
                        } catch(Exception e) {
                            out.println("<tr><td colspan='5'>Error en BD: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
        <a href="LogoutServlet" class="btn btn-secondary mt-3">Cerrar sesión</a>
    </div>
</body>
</html>