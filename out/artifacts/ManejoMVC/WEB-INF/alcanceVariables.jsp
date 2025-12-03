<%--
  Created by IntelliJ IDEA.
  User: Usuario
  Date: 25/11/2025
  Time: 09:24 a. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Alcance de Variables</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="center">
    <h1>Alcance de Variables</h1>
    <br/>

    Variable request:<br/>
    Base: ${rectanguloRequest.base}<br/>
    Altura: ${rectanguloRequest.altura}<br/>
    Area: ${rectanguloRequest.area}<br/><br/>

    Variable session:<br/>
    Base: ${rectanguloSession.base}<br/>
    Altura: ${rectanguloSession.altura}<br/>
    Area: ${rectanguloSession.area}<br/><br/>

    Variable application:<br/>
    Base: ${rectanguloApplication.base}<br/>
    Altura: ${rectanguloApplication.altura}<br/>
    Area: ${rectanguloApplication.area}<br/><br/>

    <a href="${pageContext.request.contextPath}/index.jsp">Regresar al inicio</a>
</div>
</body>
</html>
