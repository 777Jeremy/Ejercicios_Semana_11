<%-- 
    Document   : login
    Created on : 15 nov. 2025, 23:02:47
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // datos del formulario
    String rol = request.getParameter("rol");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    // validar que no vengan vacíos
    if (rol == null || email == null || password == null) {
        request.setAttribute("error", "Completa todos los campos.");
        request.getRequestDispatcher("index.jsp").forward(request, response);
        return;
    }

    rol = rol.trim();
    email = email.trim();
    password = password.trim();

    // VALIDACIONES SEGÚN ROL
    if (rol.equals("admin") && email.equalsIgnoreCase("admin@upla.edu.pe") && password.equals("admin123")) {
        response.sendRedirect("admin.jsp");
        return;
    }

    if (rol.equals("docente") && email.equalsIgnoreCase("docente@upla.edu.pe") && password.equals("docente123")) {
        response.sendRedirect("docente.jsp");
        return;
    }

    if (rol.equals("alumno") && email.equalsIgnoreCase("alumno@upla.edu.pe") && password.equals("alumno123")) {
        response.sendRedirect("estudiante.jsp");
        return;
    }

    // SI NADA COINCIDE → ERROR
    request.setAttribute("error", "Credenciales incorrectas.");
    request.getRequestDispatcher("index.jsp").forward(request, response);
%>
