<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate, private");
    response.setHeader("Pragma", "no-cache");
    response.setHeader("Expires", "0");
    response.setDateHeader("Expires", -1);

    String nUsuario = (String) session.getAttribute("nUsuario");
    if (nUsuario == null || nUsuario.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Operación Exitosa - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: transparent;
            color: #e0e0e0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 60vh;
            padding: 40px;
        }
        .icon { font-size: 56px; margin-bottom: 20px; }
        .msg { font-size: 20px; color: #6bcb77; margin-bottom: 20px; text-align: center; }
        a {
            padding: 10px 24px;
            background: #00d4ff;
            color: #0d0d0d;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s;
        }
        a:hover { background: #0099cc; }
    </style>
</head>
<body>
    <div class="icon">✅</div>
    <p class="msg">Operación realizada con éxito.</p>
    <a href="cpanel.jsp">Volver al Panel</a>
</body>
</html>
