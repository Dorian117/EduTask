<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.UsuarioDAO, modelo.Usuario, java.util.List" %>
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
    List<Usuario> lista = new UsuarioDAO().listar();
    String msg = request.getParameter("msg");
    String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Usuarios - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .btn-primary { padding: 8px 18px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 13px; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-danger { padding: 5px 12px; background: #ff4757; color: #fff; border: none; border-radius: 6px; cursor: pointer; font-size: 12px; text-decoration: none; transition: all 0.3s; }
        .btn-danger:hover { background: #cc3344; }
        .btn-secondary { padding: 5px 12px; background: #2a2a4a; color: #e0e0e0; border: none; border-radius: 6px; cursor: pointer; font-size: 12px; text-decoration: none; transition: all 0.3s; }
        .btn-secondary:hover { background: #3a3a6a; }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th { background: #1a1a2e; color: #00d4ff; padding: 10px 12px; text-align: left; border-bottom: 2px solid #2a2a4a; }
        td { padding: 10px 12px; border-bottom: 1px solid #2a2a4a; color: #e0e0e0; }
        tr:nth-child(even) { background: #0d0d1a; }
        tr:hover { background: #16213e; }
        .msg-success { background: rgba(107,203,119,0.15); border: 1px solid #6bcb77; color: #6bcb77; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .msg-error   { background: rgba(255,71,87,0.15); border: 1px solid #ff4757; color: #ff4757; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
    </style>
</head>
<body>
<h2>👥 Gestión de Usuarios</h2>
<% if ("ok".equals(msg)) { %><div class="msg-success">✅ Operación realizada correctamente</div><% } %>
<% if (err != null && !err.isEmpty()) { %><div class="msg-error">⚠ <%= err %></div><% } %>

<div class="card">
    <div class="top-bar">
        <span style="color:#a0a0b0; font-size:13px"><%= lista.size() %> usuario(s) registrado(s)</span>
        <a href="regUsuario.jsp" class="btn-primary">+ Nuevo Usuario</a>
    </div>
    <table>
        <thead>
            <tr>
                <th>ID</th><th>Documento</th><th>Nombre</th><th>Apellido</th>
                <th>Email</th><th>Usuario</th><th>Perfil</th><th>Editar</th><th>Eliminar</th>
            </tr>
        </thead>
        <tbody>
            <% for (Usuario u : lista) { %>
            <tr>
                <td><%= u.getIdusu() %></td>
                <td><%= u.getNum_docu() %></td>
                <td><%= u.getNombre() %></td>
                <td><%= u.getApellido() %></td>
                <td><%= u.getEmail() %></td>
                <td><strong><%= u.getUsuario() %></strong></td>
                <td><%= u.getId_perfil() %></td>
                <td><a href="Editar.jsp?id=<%= u.getIdusu() %>" class="btn-secondary">✏ Editar</a></td>
                <td>
                    <a href="ctrolEliminarUsuario?id=<%= u.getIdusu() %>"
                       class="btn-danger"
                       onclick="return confirm('¿Eliminar el usuario <%= u.getUsuario() %>?')">
                        🗑 Eliminar
                    </a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
