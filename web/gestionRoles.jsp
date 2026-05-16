<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.PerfilDAO, modelo.Perfil, modelo.Actividad, java.util.List" %>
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

    PerfilDAO dao               = new PerfilDAO();
    List<Perfil>    perfiles    = dao.listarPerfiles();
    List<Actividad> actividades = dao.listarActividades();

    String error   = request.getParameter("error");
    String idError = request.getParameter("idPerfil");
    String msg     = request.getParameter("msg");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestión de Roles - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        h3 { color: #00d4ff; font-size: 16px; margin: 0 0 12px 0; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text] { width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a; border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s; }
        input[type=text]:focus { outline: none; border-color: #00d4ff; }
        .checks { display: flex; flex-wrap: wrap; gap: 8px 20px; margin: 8px 0 14px 0; }
        .checks label { font-size: 13px; color: #c0c0d0; cursor: pointer; display: flex; align-items: center; gap: 5px; }
        .checks label:hover { color: #00d4ff; }
        .checks input[type=checkbox] { accent-color: #00d4ff; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-danger { padding: 5px 12px; background: #ff4757; color: #fff; border: none; border-radius: 6px; cursor: pointer; font-size: 12px; text-decoration: none; transition: all 0.3s; }
        .btn-danger:hover { background: #cc3344; }
        .btn-secondary { padding: 5px 12px; background: #2a2a4a; color: #e0e0e0; border: none; border-radius: 6px; cursor: pointer; font-size: 12px; text-decoration: none; transition: all 0.3s; }
        .btn-secondary:hover { background: #3a3a6a; }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th { background: #1a1a2e; color: #00d4ff; padding: 10px 12px; text-align: left; border-bottom: 2px solid #2a2a4a; }
        td { padding: 10px 12px; border-bottom: 1px solid #2a2a4a; color: #e0e0e0; vertical-align: top; }
        tr:nth-child(even) { background: #0d0d1a; }
        tr:hover { background: #16213e; }
        .msg-success { background: rgba(107,203,119,0.15); border: 1px solid #6bcb77; color: #6bcb77; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .msg-error   { background: rgba(255,71,87,0.15); border: 1px solid #ff4757; color: #ff4757; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .acts-lista { font-size: 12px; color: #a0a0b0; }
    </style>
</head>
<body>
<h2>🛡 Gestión de Roles y Permisos</h2>

<% if ("ok".equals(msg)) { %><div class="msg-success">✅ Operación realizada correctamente</div><% } %>

<%
    if ("tieneUsuarios".equals(error) && idError != null) {
        PerfilDAO daoErr = new PerfilDAO();
        modelo.Perfil pErr = daoErr.buscarPerfil(Integer.parseInt(idError));
        String nomErr = pErr != null ? pErr.getPerfil() : "ID " + idError;
%>
<div class="msg-error">⚠ No se puede eliminar el rol "<strong><%= nomErr %></strong>" porque tiene usuarios asignados.</div>
<% } %>

<!-- CREAR ROL -->
<div class="card">
    <h3>➕ Crear nuevo rol</h3>
    <form action="controladorPerfil?accion=crear" method="POST">
        <div class="form-group">
            <label>Nombre del rol *</label>
            <input type="text" name="nombrePerfil" maxlength="30" required placeholder="Ej: Estudiante">
        </div>
        <div class="form-group">
            <label>Actividades permitidas</label>
            <div class="checks">
                <% for (Actividad a : actividades) { %>
                <label>
                    <input type="checkbox" name="actividades[]" value="<%= a.getId_actividad() %>">
                    <%= a.getNom_actividad() %>
                </label>
                <% } %>
            </div>
        </div>
        <button type="submit" class="btn-primary">Crear Rol</button>
    </form>
</div>

<!-- TABLA DE ROLES -->
<div class="card">
    <h3>📋 Roles existentes</h3>
    <table>
        <thead>
            <tr><th>ID</th><th>Nombre</th><th>Actividades</th><th>Editar</th><th>Eliminar</th></tr>
        </thead>
        <tbody>
            <% for (Perfil p : perfiles) {
                   List<Integer> idsAsig = dao.obtenerActividadesDePerfil(p.getId_perfil());
                   StringBuilder sbActs  = new StringBuilder();
                   for (Actividad a : actividades) {
                       if (idsAsig.contains(a.getId_actividad())) {
                           if (sbActs.length() > 0) sbActs.append(", ");
                           sbActs.append(a.getNom_actividad());
                       }
                   }
                   String actsStr = sbActs.length() > 0 ? sbActs.toString() : "— sin actividades —";
            %>
            <tr>
                <td><%= p.getId_perfil() %></td>
                <td><strong><%= p.getPerfil() %></strong></td>
                <td class="acts-lista"><%= actsStr %></td>
                <td>
                    <a href="editarRol.jsp?id=<%= p.getId_perfil() %>" class="btn-secondary">✏ Editar</a>
                </td>
                <td>
                    <a href="controladorPerfil?accion=eliminar&idPerfil=<%= p.getId_perfil() %>"
                       class="btn-danger"
                       onclick="return confirm('¿Eliminar el rol <%= p.getPerfil() %>?')">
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
