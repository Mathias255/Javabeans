<%--
  Created by IntelliJ IDEA.
  Autores: Dilan Salazar, Alexis González
  Fecha: 25/11/2025
  Descripción: Página JSP que despliega variables almacenadas en los alcances
               request, session y application. Los datos provienen del servlet.
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Alcance de Variables</title>
    <!-- Importación del archivo CSS para estilos -->
    <link rel="stylesheet" href="styles.css">
</head>

<body>
<div class="center">
    <h1>Alcance de Variables</h1>
    <br/>

    <!-- Variables disponibles únicamente durante la petición actual -->
    Variable request:<br/>
    Base: ${rectanguloRequest.base}<br/>
    Altura: ${rectanguloRequest.altura}<br/>
    Area: ${rectanguloRequest.area}<br/><br/>


    <!-- Variables que pertenecen a la sesión del usuario -->
    Variable session:<br/>
    Base: ${rectanguloSession.base}<br/>
    Altura: ${rectanguloSession.altura}<br/>
    Area: ${rectanguloSession.area}<br/><br/>


    <!-- Variables accesibles por toda la aplicación (todos los usuarios y sesiones) -->
    Variable application:<br/>
    Base: ${rectanguloApplication.base}<br/>
    Altura: ${rectanguloApplication.altura}<br/>
    Area: ${rectanguloApplication.area}<br/><br/>


    <!-- Enlace para volver al inicio -->
    <a href="${pageContext.request.contextPath}/index.jsp">Regresar al inicio</a>
</div>
</body>
</html>
