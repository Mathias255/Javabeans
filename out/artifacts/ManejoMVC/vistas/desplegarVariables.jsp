<%--
  Created by IntelliJ IDEA.
  User: Usuario
  Date: 25/11/2025
  Time: 09:22 a. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" import="modelo.*" %>
<html>
<head>
    <title>Despliegue de variables</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="center">
    <h1>Despliegue de Variables</h1>

    Variable en alcance request: ${mensaje}
    <br/><br/>

    Variable en alcance sesión:
    <br/>
    Rectángulo:<br/>
    Base: ${rectangulo.base}<br/>
    Altura: ${rectangulo.altura}<br/>
    Area: ${rectangulo.area}<br/><br/>

    <a href="${pageContext.request.contextPath}/index.jsp">Regresar al inicio</a>
</div>
</body>
</html>


