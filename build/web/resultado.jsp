<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado Registro</title>
</head>
<body>

    <h1>Usuario Registrado</h1>

    <p>
        <strong>Nombre:</strong>
        <%= request.getAttribute("nombre") %>
    </p>

    <p>
        <strong>Correo:</strong>
        <%= request.getAttribute("correo") %>
    </p>

    <br>

    <a href="index.html">Volver al formulario</a>

</body>
</html>
