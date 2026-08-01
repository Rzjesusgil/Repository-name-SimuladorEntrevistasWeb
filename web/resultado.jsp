<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <!-- Framework Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <title>Resultado del Registro</title>

</head>

<body class="bg-light">

    <!-- Contenedor principal -->
    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-6">

                <!-- Tarjeta de resultado -->
                <div class="card shadow">

                    <div class="card-header bg-success text-white text-center">

                        <h3>Usuario Registrado Correctamente</h3>

                    </div>

                    <div class="card-body">

                        <!-- Mostrar el nombre recibido desde el Servlet -->
                        <p class="fs-5">
                            <strong>Nombre:</strong>
                            <%= request.getAttribute("nombre") %>
                        </p>

                        <!-- Mostrar el correo recibido desde el Servlet -->
                        <p class="fs-5">
                            <strong>Correo:</strong>
                            <%= request.getAttribute("correo") %>
                        </p>

                        <div class="d-grid mt-4">

                            <!-- Botón para regresar al formulario -->
                            <a href="index.html" class="btn btn-primary">
                                Volver al formulario
                            </a>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>

</body>
</html>