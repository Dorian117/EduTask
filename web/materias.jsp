<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.MateriaDAO, modelo.TareaDAO, modelo.Materia, java.util.List" %>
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

    TareaDAO  tDao  = new TareaDAO();
    MateriaDAO dao  = new MateriaDAO();
    int idusu       = tDao.getIdUsuario(nUsuario);

    List<Materia> lista = idusu > 0 ? dao.listar(idusu) : new java.util.ArrayList<>();

    String editarId = request.getParameter("editar");
    Materia editar  = null;
    if (editarId != null) editar = dao.buscar(Integer.parseInt(editarId));

    String msg = request.getParameter("msg");
    String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Materias - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        h3 { color: #00d4ff; font-size: 16px; margin: 0 0 14px 0; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text], input[type=color] { width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a; border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s; }
        input[type=color] { height: 40px; padding: 4px 8px; cursor: pointer; }
        textarea { width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a; border-radius: 8px; color: #e0e0e0; font-size: 14px; resize: vertical; min-height: 70px; transition: border-color 0.3s; }
        input:focus, textarea:focus { outline: none; border-color: #00d4ff; }
        .form-row { display: grid; grid-template-columns: 1fr 120px; gap: 14px; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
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
        .color-dot { width: 18px; height: 18px; border-radius: 50%; display: inline-block; vertical-align: middle; margin-right: 6px; border: 2px solid rgba(255,255,255,0.2); }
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
<h2>📚 Mis Materias</h2>

<% if ("ok".equals(msg)) { %><div class="msg-success">✅ Operación realizada correctamente</div><% } %>
<% if (err != null && !err.isEmpty()) { %><div class="msg-error">⚠ <%= err %></div><% } %>

<!-- FORMULARIO CREAR / EDITAR -->
<div class="card">
    <h3><%= editar != null ? "✏ Editar Materia" : "➕ Nueva Materia" %></h3>
    <form id="frmMateria" action="controladorMateria"
          method="POST" onsubmit="return validarFormulario('frmMateria')">
        <input type="hidden" name="accion" value="<%= editar != null ? "editar" : "crear" %>">
        <% if (editar != null) { %>
        <input type="hidden" name="id" value="<%= editar.getId_materia() %>">
        <% } %>
        <div class="form-row">
            <div class="form-group">
                <label>Nombre de la materia *</label>
                <input type="text" name="nombre" maxlength="60" required
                       value="<%= editar != null ? editar.getNombre() : "" %>"
                       placeholder="Ej: Matemáticas">
            </div>
            <div class="form-group">
                <label>Color</label>
                <input type="color" name="color"
                       value="<%= editar != null ? editar.getColor() : "#00d4ff" %>">
            </div>
        </div>
        <div class="form-group">
            <label>Descripción</label>
            <textarea name="descripcion" placeholder="Descripción breve de la materia"><%= editar != null && editar.getDescripcion() != null ? editar.getDescripcion() : "" %></textarea>
        </div>
        <div class="err-inline" id="msg-error-frmMateria"></div>
        <div style="display:flex; gap:10px">
            <button type="submit" class="btn-primary">
                <%= editar != null ? "Actualizar" : "Guardar" %>
            </button>
            <% if (editar != null) { %>
            <a href="materias.jsp" class="btn-secondary">Cancelar</a>
            <% } %>
        </div>
    </form>
</div>

<!-- TABLA DE MATERIAS -->
<div class="card">
    <h3>📋 Mis materias registradas</h3>
    <% if (lista.isEmpty()) { %>
    <p style="color:#a0a0b0; text-align:center; padding:20px">No tienes materias registradas aún.</p>
    <% } else { %>
    <table>
        <thead>
            <tr><th>Color</th><th>Nombre</th><th>Descripción</th><th>Editar</th><th>Eliminar</th></tr>
        </thead>
        <tbody>
            <% for (Materia m : lista) { %>
            <tr>
                <td><span class="color-dot" style="background:<%= m.getColor() %>"></span></td>
                <td><strong><%= m.getNombre() %></strong></td>
                <td style="color:#a0a0b0; font-size:13px"><%= m.getDescripcion() != null ? m.getDescripcion() : "" %></td>
                <td><a href="materias.jsp?editar=<%= m.getId_materia() %>" class="btn-secondary">✏ Editar</a></td>
                <td>
                    <a href="controladorMateria?accion=eliminar&id=<%= m.getId_materia() %>"
                       class="btn-danger"
                       onclick="return confirm('¿Eliminar la materia <%= m.getNombre() %>?')">
                        🗑 Eliminar
                    </a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <% } %>
</div>
</body>
</html>
