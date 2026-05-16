<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.ExamenDAO, modelo.MateriaDAO, modelo.TareaDAO, modelo.Examen, modelo.Materia, java.util.List" %>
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

    TareaDAO   tDao  = new TareaDAO();
    ExamenDAO  eDao  = new ExamenDAO();
    MateriaDAO mDao  = new MateriaDAO();
    int idusu        = tDao.getIdUsuario(nUsuario);

    List<Examen>  lista    = idusu > 0 ? eDao.listar(idusu) : new java.util.ArrayList<>();
    List<Materia> materias = idusu > 0 ? mDao.listar(idusu) : new java.util.ArrayList<>();

    String editarId = request.getParameter("editar");
    Examen editar   = null;
    String fechaEdit = "";
    if (editarId != null) {
        editar = eDao.buscar(Integer.parseInt(editarId));
        if (editar != null && editar.getFecha_hora() != null) {
            fechaEdit = editar.getFecha_hora().substring(0, 16).replace(" ", "T");
        }
    }

    String msg = request.getParameter("msg");
    String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exámenes - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        h3 { color: #00d4ff; font-size: 16px; margin: 0 0 14px 0; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text], input[type=datetime-local], select, textarea {
            width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a;
            border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s;
        }
        input:focus, select:focus, textarea:focus { outline: none; border-color: #00d4ff; }
        textarea { resize: vertical; min-height: 70px; }
        .form-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px,1fr)); gap: 14px; }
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
<h2>📅 Gestión de Exámenes</h2>

<% if ("ok".equals(msg)) { %><div class="msg-success">✅ Operación realizada correctamente</div><% } %>
<% if (err != null && !err.isEmpty()) { %><div class="msg-error">⚠ <%= err %></div><% } %>

<!-- FORMULARIO -->
<div class="card">
    <h3><%= editar != null ? "✏ Editar Examen" : "➕ Nuevo Examen" %></h3>
    <form id="frmExamen" action="controladorExamen" method="POST"
          onsubmit="return validarFormulario('frmExamen')">
        <input type="hidden" name="accion" value="<%= editar != null ? "editar" : "crear" %>">
        <% if (editar != null) { %>
        <input type="hidden" name="id" value="<%= editar.getId_examen() %>">
        <% } %>
        <div class="form-group">
            <label>Título del examen *</label>
            <input type="text" name="titulo" maxlength="100" required
                   value="<%= editar != null ? editar.getTitulo() : "" %>"
                   placeholder="Ej: Examen de Cálculo I">
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Fecha y hora *</label>
                <input type="datetime-local" name="fecha_hora" required
                       value="<%= fechaEdit %>">
            </div>
            <div class="form-group">
                <label>Lugar</label>
                <input type="text" name="lugar" maxlength="100"
                       value="<%= editar != null && editar.getLugar() != null ? editar.getLugar() : "" %>"
                       placeholder="Ej: Aula 203">
            </div>
            <div class="form-group">
                <label>Materia</label>
                <select name="id_materia">
                    <option value="0">-- Sin materia --</option>
                    <% for (Materia m : materias) {
                           boolean sel = editar != null && editar.getId_materia() == m.getId_materia(); %>
                    <option value="<%= m.getId_materia() %>" <%= sel ? "selected" : "" %>><%= m.getNombre() %></option>
                    <% } %>
                </select>
            </div>
        </div>
        <div class="form-group">
            <label>Descripción / Temas</label>
            <textarea name="descripcion" placeholder="Temas que entran en el examen..."><%= editar != null && editar.getDescripcion() != null ? editar.getDescripcion() : "" %></textarea>
        </div>
        <div class="err-inline" id="msg-error-frmExamen"></div>
        <div style="display:flex; gap:10px">
            <button type="submit" class="btn-primary"><%= editar != null ? "Actualizar" : "Guardar Examen" %></button>
            <% if (editar != null) { %>
            <a href="examenes.jsp" class="btn-secondary">Cancelar</a>
            <% } %>
        </div>
    </form>
</div>

<!-- TABLA -->
<div class="card">
    <h3>📋 Mis exámenes</h3>
    <% if (lista.isEmpty()) { %>
    <p style="color:#a0a0b0; text-align:center; padding:20px">No tienes exámenes registrados aún.</p>
    <% } else { %>
    <table>
        <thead>
            <tr><th>Título</th><th>Materia</th><th>Fecha y hora</th><th>Lugar</th><th>Editar</th><th>Eliminar</th></tr>
        </thead>
        <tbody>
            <% for (Examen ex : lista) {
                   String fecha = ex.getFecha_hora() != null ? ex.getFecha_hora().substring(0,16) : "—";
            %>
            <tr>
                <td><strong><%= ex.getTitulo() %></strong></td>
                <td style="color:#a0a0b0"><%= ex.getNombreMateria() != null ? ex.getNombreMateria() : "—" %></td>
                <td style="white-space:nowrap; font-size:13px"><%= fecha %></td>
                <td><%= ex.getLugar() != null ? ex.getLugar() : "—" %></td>
                <td><a href="examenes.jsp?editar=<%= ex.getId_examen() %>" class="btn-secondary">✏ Editar</a></td>
                <td>
                    <a href="controladorExamen?accion=eliminar&id=<%= ex.getId_examen() %>"
                       class="btn-danger"
                       onclick="return confirm('¿Eliminar este examen?')">🗑</a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <% } %>
</div>
</body>
</html>
