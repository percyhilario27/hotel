<%@page contentType="text/html" pageEncoding="UTF-8"%>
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

<div class="container py-5">
    <div class="search-bar mb-5">
        <form class="row g-3 align-items-end">
            <div class="col-md-4">
                <label class="form-small text-muted">Entrada</label>
                <input type="date" class="form-control form-control-lg rounded-pill">
            </div>
            <div class="col-md-4">
                <label class="form-small text-muted">Salida</label>
                <input type="date" class="form-control form-control-lg rounded-pill">
            </div>
            <div class="col-md-4">
                <button type="submit" class="btn btn-dark btn-lg w-100 rounded-pill">Buscar</button>
            </div>
        </form>
    </div>

    <h3 class="mb-4 fw-bold">Habitaciones Disponibles</h3>

    <div class="row g-4">
        <div class="col-12 col-md-6 col-lg-4">
            <div class="card room-card h-100">
                <img src="https://images.unsplash.com/photo-1566665797739-1670de7a821e" class="card-img-top room-img" alt="Habitación">
                <div class="card-body p-4">
                    <h5 class="fw-bold">Habitación Superior</h5>
                    <p class="text-muted small">Vista al mar, 2 huéspedes</p>
                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <h4 class="text-primary fw-bold">S/ 200 <small class="text-muted fs-6">/ noche</small></h4>
                    </div>
                    <a href="#" class="btn btn-reserve mt-3">Reservar</a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>