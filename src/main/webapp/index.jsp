<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Hotel Collacocha - Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex align-items-center justify-content-center vh-100 bg-light">
    <div class="card p-4 shadow-sm text-center" style="width: 100%; max-width: 400px; border-radius: 15px;">
        <h2 class="mb-4 fw-bold">Bienvenido de nuevo</h2>
        
        <% if(request.getParameter("error") != null) { %>
            <div class="alert alert-danger mb-3">Correo o contraseña incorrectos.</div>
        <% } %>
        
        <form action="LoginServlet" method="POST">
            <div class="mb-3">
                <input type="email" name="email" class="form-control form-control-lg bg-light" placeholder="Correo" required>
            </div>
            <div class="mb-4">
                <input type="password" name="password" class="form-control form-control-lg bg-light" placeholder="Contraseña" required>
            </div>
            <button type="submit" class="btn btn-dark btn-lg w-100 mb-3 rounded-pill">Continuar</button>
        </form>
        
        <p class="mt-4 text-muted" style="font-size: 0.8rem;">
            Al hacer clic en continuar, aceptas nuestros términos.
        </p>
    </div>
</body>
</html>