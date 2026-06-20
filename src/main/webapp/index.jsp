<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Elemento JSP: Scriptlet
    String appName = "Gestor CyberCafé";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= appName %></title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 800px; margin: auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: center; }
        th { background-color: #007bff; color: white; }
        form { margin-top: 20px; padding: 15px; background: #e9ecef; border-radius: 5px; }
        input[type="text"], select { padding: 8px; margin-right: 10px; }
        input[type="submit"] { padding: 8px 15px; background-color: #28a745; color: white; border: none; cursor: pointer; border-radius: 4px;}
        input[type="submit"]:hover { background-color: #218838; }
    </style>
</head>
<body>
    <div class="container">
        <h1><%= appName %> - Gestión de Equipos</h1>
        
        <!-- HTML form con servlets utilizando método POST -->
        <form action="${pageContext.request.contextPath}/computers" method="POST">
            <h3>Añadir Nuevo Equipo</h3>
            <label for="name">Nombre:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="status">Estado:</label>
            <select id="status" name="status">
                <option value="Available">Disponible</option>
                <option value="In Use">En Uso</option>
                <option value="Maintenance">Mantenimiento</option>
            </select>
            
            <input type="submit" value="Guardar Equipo">
        </form>

        <h2>Lista de Equipos Actuales</h2>
        
        <!-- Elemento JSP: JSTL y request get (redirección si se accede directamente) -->
        <c:if test="${empty computers}">
            <% response.sendRedirect(request.getContextPath() + "/computers"); %>
        </c:if>

        <c:if test="${not empty computers}">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nombre de Equipo</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="computer" items="${computers}">
                        <tr>
                            <td>${computer.id}</td>
                            <td>${computer.name}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${computer.status == 'Available'}"><span style="color:green;font-weight:bold;">${computer.status}</span></c:when>
                                    <c:when test="${computer.status == 'In Use'}"><span style="color:red;font-weight:bold;">${computer.status}</span></c:when>
                                    <c:otherwise><span style="color:orange;font-weight:bold;">${computer.status}</span></c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
    </div>
</body>
</html>
