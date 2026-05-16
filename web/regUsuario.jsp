<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.PerfilDAO, modelo.Perfil, java.util.List" %>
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
    List<Perfil> perfiles = new PerfilDAO().listarPerfiles();
    String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Nuevo Usuario - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text], input[type=email], input[type=password], select {
            width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a;
            border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s;
        }
        input:focus, select:focus { outline: none; border-color: #00d4ff; }
        .form-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px,1fr)); gap: 14px; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-secondary { padding: 9px 18px; background: #2a2a4a; color: #e0e0e0; border: none; border-radius: 8px; cursor: pointer; font-size: 14px; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-secondary:hover { background: #3a3a6a; }
        .msg-error { background: rgba(255,71,87,0.15); border: 1px solid #ff4757; color: #ff4757; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .err-inline { color: #ff4757; font-size: 13px; margin-top: 6px; min-height: 16px; }
    </style>
    <script>
    function validarFormulario(formId) {
        const form = document.getElementById(formId);
        const campos = form.querySelectorAll('[required]');
        let valido = true;
        campos.forEach(c => {
            if (!c.value.trim()) { c.style.border = '1px solid #ff4757'; valido = false; }
            else c.style.border = '1px solid #2a2a4a';
        });
        if (!valido) document.getElementById('msg-error-' + formId).textContent = 'Por favor completa todos los campos requeridos';
        return valido;
    }
    </script>
</head>
<body>
<h2>➕ Registrar Nuevo Usuario</h2>
<% if (err != null && !err.isEmpty()) { %><div class="msg-error">⚠ <%= err %></div><% } %>
<div class="card">
    <form id="frmUsuario" action="controladorUsuario" method="POST"
          onsubmit="return validarFormulario('frmUsuario')">
        <div class="form-row">
            <div class="form-group">
                <label>Número de Documento *</label>
                <input type="text" name="num_docu" required maxlength="20">
            </div>
            <div class="form-group">
                <label>Perfil / Rol *</label>
                <select name="id_perfil" required>
                    <option value="">-- Selecciona un rol --</option>
                    <% for (Perfil p : perfiles) { %>
                    <option value="<%= p.getId_perfil() %>"><%= p.getPerfil() %></option>
                    <% } %>
                </select>
            </div>
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Nombre *</label>
                <input type="text" name="nombre" required maxlength="30">
            </div>
            <div class="form-group">
                <label>Apellido *</label>
                <input type="text" name="apellido" required maxlength="30">
            </div>
        </div>
        <div class="form-group">
            <label>Email *</label>
            <input type="email" name="email" required maxlength="60">
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Usuario *</label>
                <input type="text" name="usuario" required maxlength="20">
            </div>
            <div class="form-group">
                <label>Contraseña *</label>
                <input type="password" name="clave" required maxlength="8">
            </div>
        </div>
        <div class="err-inline" id="msg-error-frmUsuario"></div>
        <div style="display:flex; gap:10px; margin-top:8px">
            <button type="submit" class="btn-primary">Guardar Usuario</button>
            <a href="listarUsuarios.jsp" class="btn-secondary">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
