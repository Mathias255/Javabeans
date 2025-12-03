<%--
  Created by IntelliJ IDEA.
  User: Usuario
  Date: 25/11/2025
  Time: 09:19 a. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" import="controlador.*" %>
<html>
<head>
    <title>Alcance de Variables</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="center">
    <h1>Manejo MVC</h1>
    <br/>
    <div class="msg-green">${mensaje}</div>
    <br/>
    <a href="${pageContext.request.contextPath}/ServletControlador">
        Link al servlet controlador SIN parámetros
    </a>
    <br/><br/>
    <a href="${pageContext.request.contextPath}/ServletControlador?accion=agregarVariables">
        Link al servlet controlador para agregar las variables
    </a>
    <br/><br/>
    <a href="${pageContext.request.contextPath}/ServletControlador?accion=listarVariables">
        Link al servlet controlador para listar variables
    </a>
</div>
</body>
</html>

