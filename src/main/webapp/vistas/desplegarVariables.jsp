<%--
  Created by IntelliJ IDEA.
  Autores: Dilan Salazar, Alexis González
  Fecha: 25/11/2025
  Descripción: Página JSP encargada de mostrar variables almacenadas en
               distintos alcances (request, sesión, etc.)
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" import="modelo.*" %>

<html>
<head>
    <title>Despliegue de variables</title>
    <!-- Importación de hoja de estilos -->
    <link rel="stylesheet" href="styles.css">
</head>

<body>
<div class="center">
    <h1>Despliegue de Variables</h1>

    <!-- Mostrar variable enviada mediante alcance request -->
    Variable en alcance request: ${mensaje}
    <br/><br/>

    <!-- Datos almacenados en la sesión del usuario -->
    Variable en alcance sesión:
    <br/>

    <!-- Se despliega la información del objeto Rectangulo obtenido desde sesión -->
    Rectángulo:<br/>
    Base: ${rectangulo.base}<br/>
    Altura: ${rectangulo.altura}<br/>
    Area: ${rectangulo.area}<br/><br/>

    <!-- Enlace para regresar a la página principal -->
    <a href="${pageContext.request.contextPath}/index.jsp">Regresar al inicio</a>
</div>
</body>
</html>
