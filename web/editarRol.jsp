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

    String idParam = request.getParameter("id");
    if (idParam == null) { response.sendRedirect("gestionRoles.jsp"); return; }
    int idPerfil = Integer.parseInt(idParam);

    PerfilDAO dao               = new PerfilDAO();
    Perfil    perfil            = dao.buscarPerfil(idPerfil);
    List<Actividad> actividades = dao.listarActividades();
    List<Integer>   asignadas   = dao.obtenerActividadesDePerfil(idPerfil);

    if (perfil == null) { response.sendRedirect("gestionRoles.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Rol - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .rol-nombre { font-size: 20px; font-weight: bold; color: #00d4ff; margin-bottom: 16px; }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        .checks { display: flex; flex-wrap: wrap; gap: 10px 24px; margin: 8px 0 20px 0; }
        .checks label { font-size: 13px; color: #c0c0d0; cursor: pointer; display: flex; align-items: center; gap: 5px; }
        .checks label:hover { color: #00d4ff; }
        .checks input[type=checkbox] { accent-color: #00d4ff; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-secondary { padding: 9px 18px; background: #2a2a4a; color: #e0e0e0; border: none; border-radius: 8px; cursor: pointer; font-size: 14px; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-secondary:hover { background: #3a3a6a; }
    </style>
</head>
<body>
<h2>✏ Editar Permisos del Rol</h2>
<div class="card">
    <div class="rol-nombre">🛡 <%= perfil.getPerfil() %></div>
    <p style="color:#a0a0b0; font-size:13px; margin-bottom:16px">Selecciona las actividades que este rol puede acceder:</p>
    <form action="controladorPerfil?accion=editar" method="POST">
        <input type="hidden" name="idPerfil" value="<%= perfil.getId_perfil() %>">
        <div class="form-group">
            <label>Actividades</label>
            <div class="checks">
                <% for (Actividad a : actividades) {
                       boolean marcado = asignadas.contains(a.getId_actividad());
                %>
                <label>
                    <input type="checkbox" name="actividades[]"
                           value="<%= a.getId_actividad() %>" <%= marcado ? "checked" : "" %>>
                    <%= a.getNom_actividad() %>
                    <small style="color:#555">(<%= a.getEnlace() %>)</small>
                </label>
                <% } %>
            </div>
        </div>
        <div style="display:flex; gap:10px">
            <button type="submit" class="btn-primary">Guardar Cambios</button>
            <a href="gestionRoles.jsp" class="btn-secondary">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
