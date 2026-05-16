<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.HorarioDAO, modelo.MateriaDAO, modelo.TareaDAO, modelo.Horario, modelo.Materia, java.util.List" %>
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

    TareaDAO   tDao = new TareaDAO();
    HorarioDAO hDao = new HorarioDAO();
    MateriaDAO mDao = new MateriaDAO();
    int idusu       = tDao.getIdUsuario(nUsuario);

    List<Horario> lista    = idusu > 0 ? hDao.listar(idusu) : new java.util.ArrayList<>();
    List<Materia> materias = idusu > 0 ? mDao.listar(idusu) : new java.util.ArrayList<>();

    String msg = request.getParameter("msg");
    String err = request.getParameter("error");

    String[] dias = {"Lunes","Martes","Miercoles","Jueves","Viernes","Sabado","Domingo"};
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Horario - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        h3 { color: #00d4ff; font-size: 16px; margin: 0 0 14px 0; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text], input[type=time], select {
            width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a;
            border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s;
        }
        input:focus, select:focus { outline: none; border-color: #00d4ff; }
        .form-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px,1fr)); gap: 14px; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-danger { padding: 5px 12px; background: #ff4757; color: #fff; border: none; border-radius: 6px; cursor: pointer; font-size: 12px; text-decoration: none; transition: all 0.3s; }
        .btn-danger:hover { background: #cc3344; }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th { background: #1a1a2e; color: #00d4ff; padding: 10px 12px; text-align: left; border-bottom: 2px solid #2a2a4a; }
        td { padding: 10px 12px; border-bottom: 1px solid #2a2a4a; color: #e0e0e0; }
        tr:nth-child(even) { background: #0d0d1a; }
        tr:hover { background: #16213e; }
        .msg-success { background: rgba(107,203,119,0.15); border: 1px solid #6bcb77; color: #6bcb77; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .msg-error   { background: rgba(255,71,87,0.15); border: 1px solid #ff4757; color: #ff4757; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .dia-header { background: rgba(0,212,255,0.1); border-left: 3px solid #00d4ff; padding: 6px 12px; color: #00d4ff; font-weight: bold; font-size: 14px; margin: 8px 0 0 0; }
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
<h2>🗓 Horario Semanal</h2>

<% if ("ok".equals(msg)) { %><div class="msg-success">✅ Operación realizada correctamente</div><% } %>
<% if (err != null && !err.isEmpty()) { %><div class="msg-error">⚠ <%= err %></div><% } %>

<!-- FORMULARIO AGREGAR -->
<div class="card">
    <h3>➕ Agregar bloque al horario</h3>
    <form id="frmHorario" action="controladorHorario" method="POST"
          onsubmit="return validarFormulario('frmHorario')">
        <input type="hidden" name="accion" value="crear">
        <div class="form-row">
            <div class="form-group">
                <label>Día de la semana *</label>
                <select name="dia_semana" required>
                    <option value="">-- Selecciona --</option>
                    <% for (String d : dias) { %>
                    <option value="<%= d %>"><%= d %></option>
                    <% } %>
                </select>
            </div>
            <div class="form-group">
                <label>Hora inicio *</label>
                <input type="time" name="hora_inicio" required>
            </div>
            <div class="form-group">
                <label>Hora fin *</label>
                <input type="time" name="hora_fin" required>
            </div>
            <div class="form-group">
                <label>Aula</label>
                <input type="text" name="aula" maxlength="50" placeholder="Ej: Aula 203">
            </div>
            <div class="form-group">
                <label>Materia</label>
                <select name="id_materia">
                    <option value="0">-- Sin materia --</option>
                    <% for (Materia m : materias) { %>
                    <option value="<%= m.getId_materia() %>"><%= m.getNombre() %></option>
                    <% } %>
                </select>
            </div>
        </div>
        <div class="err-inline" id="msg-error-frmHorario"></div>
        <button type="submit" class="btn-primary">Agregar al Horario</button>
    </form>
</div>

<!-- HORARIO SEMANAL POR DÍA -->
<div class="card">
    <h3>📋 Horario de la semana</h3>
    <% if (lista.isEmpty()) { %>
    <p style="color:#a0a0b0; text-align:center; padding:20px">No tienes clases registradas aún.</p>
    <% } else {
        String diaActual = "";
        for (Horario h : lista) {
            if (!h.getDia_semana().equals(diaActual)) {
                diaActual = h.getDia_semana();
    %>
    <div class="dia-header">📅 <%= diaActual %></div>
    <table style="margin-bottom:8px">
        <thead>
            <tr><th>Hora inicio</th><th>Hora fin</th><th>Materia</th><th>Aula</th><th>Eliminar</th></tr>
        </thead>
        <tbody>
    <%  }  %>
            <tr>
                <td><%= h.getHora_inicio() != null ? h.getHora_inicio().substring(0,5) : "—" %></td>
                <td><%= h.getHora_fin()    != null ? h.getHora_fin().substring(0,5)    : "—" %></td>
                <td><strong><%= h.getNombreMateria() != null ? h.getNombreMateria() : "—" %></strong></td>
                <td><%= h.getAula() != null ? h.getAula() : "—" %></td>
                <td>
                    <a href="controladorHorario?accion=eliminar&id=<%= h.getId_horario() %>"
                       class="btn-danger"
                       onclick="return confirm('¿Eliminar este bloque?')">🗑</a>
                </td>
            </tr>
    <%  // cerrar tbody/table al cambiar de día o al final
        boolean esUltimo = lista.indexOf(h) == lista.size() - 1;
        boolean siguienteDistinto = !esUltimo && !lista.get(lista.indexOf(h)+1).getDia_semana().equals(diaActual);
        if (esUltimo || siguienteDistinto) { %>
        </tbody>
    </table>
    <%  }
        }
       }
    %>
</div>
</body>
</html>
