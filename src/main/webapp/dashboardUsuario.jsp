<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>
<%@page import="modelo.Habitacion"%>
<%@page import="java.util.List"%>
<%
    Usuario user = (Usuario) session.getAttribute("usuario");
    if (user == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    List<Habitacion> lista = (List<Habitacion>) request.getAttribute("lista");
    String fechaInicio = (String) request.getAttribute("fechaInicio");
    String fechaFin = (String) request.getAttribute("fechaFin");

    if (fechaInicio == null) fechaInicio = "";
    if (fechaFin == null) fechaFin = "";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Reserva - Hotel Collacocha</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* Estilos personalizados para el look de Figma */
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        
        .search-bar { background: white; padding: 25px; border-radius: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        
        .room-card { 
            border-radius: 25px; 
            border: none; 
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            transition: transform 0.3s ease;
        }
        .room-card:hover { transform: translateY(-10px); }
        
        .room-img { 
            height: 220px; 
            object-fit: cover; 
            border-radius: 25px 25px 0 0; 
        }
        
        .btn-reserve {
            background-color: #1a1a1a;
            color: white;
            border-radius: 50px;
            padding: 10px 30px;
            width: 100%;
        }
        .btn-reserve:hover { background-color: #333; color: white; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm mb-4">
  <div class="container">
    <a class="navbar-brand fw-bold" href="#">Hotel Collacocha</a>
    <div class="d-flex align-items-center">
        <span class="me-3">Bienvenido, <%= user.getEmail() %></span>
        <a href="LogoutServlet" class="btn btn-outline-danger btn-sm rounded-pill">Cerrar sesión</a>
    </div>
  </div>
</nav>

<div class="container py-4">

    <% if("ok".equals(request.getParameter("reserva"))) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ¡Reserva realizada con éxito!
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <% } else if("error".equals(request.getParameter("error"))) { %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            Ocurrió un error al realizar la reserva. Por favor intente nuevamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <% } %>

    <div class="search-bar mb-5">
        <form action="HabitacionServlet" method="GET" class="row g-3 align-items-end">
            <div class="col-md-4">
                <label class="form-small text-muted">Entrada</label>
                <input type="date" name="fechaInicio" class="form-control form-control-lg rounded-pill" value="<%= fechaInicio %>" required>
            </div>
            <div class="col-md-4">
                <label class="form-small text-muted">Salida</label>
                <input type="date" name="fechaFin" class="form-control form-control-lg rounded-pill" value="<%= fechaFin %>" required>
            </div>
            <div class="col-md-4">
                <button type="submit" class="btn btn-dark btn-lg w-100 rounded-pill">Buscar</button>
            </div>
        </form>
    </div>

    <h3 class="mb-4 fw-bold">Habitaciones Disponibles</h3>

    <div class="row g-4">
        <%
            if (lista != null && !lista.isEmpty()) {
                for (Habitacion hab : lista) {
        %>
        <div class="col-12 col-md-6 col-lg-4">
            <div class="card room-card h-100">
                <img src="https://images.unsplash.com/photo-1566665797739-1670de7a821e" class="card-img-top room-img" alt="Habitación">
                <div class="card-body p-4">
                    <h5 class="fw-bold"><%= hab.getTipo() %> (Hab. <%= hab.getNroHab() %>)</h5>
                    <p class="text-muted small">Excelente vista, comodidades de primera.</p>
                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <h4 class="text-primary fw-bold">S/ <%= hab.getPrecioNoche() %> <small class="text-muted fs-6">/ noche</small></h4>
                    </div>

                    <form action="ReservaServlet" method="POST" class="mt-3" onsubmit="return validarFechas(this);">
                        <input type="hidden" name="nroHab" value="<%= hab.getNroHab() %>">
                        <input type="hidden" name="fechaInicio" value="<%= fechaInicio %>" class="input-fecha-inicio">
                        <input type="hidden" name="fechaFin" value="<%= fechaFin %>" class="input-fecha-fin">
                        <button type="submit" class="btn btn-reserve">Reservar</button>
                    </form>
                </div>
            </div>
        </div>
        <%
                }
            } else {
        %>
            <div class="col-12">
                <p class="text-muted">No hay habitaciones disponibles en este momento o realiza una búsqueda de fechas.</p>
            </div>
        <%
            }
        %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function validarFechas(form) {
    var inicio = form.querySelector('.input-fecha-inicio').value;
    var fin = form.querySelector('.input-fecha-fin').value;

    if (!inicio || !fin) {
        alert("Por favor, selecciona una fecha de Entrada y Salida y presiona 'Buscar' antes de reservar.");
        return false;
    }
    return true;
}
</script>
</body>
</html>
