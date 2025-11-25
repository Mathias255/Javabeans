<%--
  Created by IntelliJ IDEA.
  Autores: Dilan Salazar, Alexis González
  Fecha: 25/11/2025
  Descripción: Página principal (index.jsp) que sirve como menú para interactuar
               con el servlet controlador usando el patrón MVC.
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" import="controlador.*" %>

<html>
<head>
    <title>Alcance de Variables</title>
    <!-- Archivo CSS para los estilos visuales -->
    <link rel="stylesheet" href="styles.css">
</head>

<body>
<div class="center">
    <h1>Manejo MVC</h1>
    <br/>

    <!-- Mensaje enviado desde el controlador (scope request) -->
    <div class="msg-green">${mensaje}</div>
    <br/>

    <!-- Link que llama al servlet sin pasar parámetros -->
    <a href="${pageContext.request.contextPath}/ServletControlador">
        Link al servlet controlador SIN parámetros
    </a>

    <br/><br/>

    <!-- Link que envía la acción para agregar variables a los distintos alcances -->
    <a href="${pageContext.request.contextPath}/ServletControlador?accion=agregarVariables">
        Link al servlet controlador para agregar las variables
    </a>

    <br/><br/>

    <!-- Link que envía la acción para mostrar las variables guardadas -->
    <a href="${pageContext.request.contextPath}/ServletControlador?accion=listarVariables">
        Link al servlet controlador para listar variables
    </a>
</div>
</body>
</html>
