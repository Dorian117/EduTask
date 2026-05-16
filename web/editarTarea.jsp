<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.TareaDAO, modelo.MateriaDAO, modelo.Tarea, modelo.Materia, java.util.List" %>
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
    if (idParam == null) { response.sendRedirect("tareas.jsp"); return; }

    TareaDAO   tDao = new TareaDAO();
    MateriaDAO mDao = new MateriaDAO();
    Tarea t = tDao.buscar(Integer.parseInt(idParam));
    if (t == null) { response.sendRedirect("tareas.jsp"); return; }

    int idusu = tDao.getIdUsuario(nUsuario);
    List<Materia> materias = idusu > 0 ? mDao.listar(idusu) : new java.util.ArrayList<>();

    String fechaEdit = "";
    if (t.getFecha_entrega() != null && t.getFecha_entrega().length() >= 16)
        fechaEdit = t.getFecha_entrega().substring(0,16).replace(" ","T");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Tarea - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text], input[type=datetime-local], select, textarea {
            width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a;
            border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s;
        }
        input:focus, select:focus, textarea:focus { outline: none; border-color: #00d4ff; }
        textarea { resize: vertical; min-height: 80px; }
        .form-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px,1fr)); gap: 14px; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-secondary { padding: 9px 18px; background: #2a2a4a; color: #e0e0e0; border: none; border-radius: 8px; cursor: pointer; font-size: 14px; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-secondary:hover { background: #3a3a6a; }
    </style>
</head>
<body>
<h2>✏ Editar Tarea</h2>
<div class="card">
    <form action="controladorTarea" method="POST">
        <input type="hidden" name="accion" value="editar">
        <input type="hidden" name="id" value="<%= t.getId_tarea() %>">
        <div class="form-group">
            <label>Título *</label>
            <input type="text" name="titulo" value="<%= t.getTitulo() %>" required maxlength="100">
        </div>
        <div class="form-group">
            <label>Descripción</label>
            <textarea name="descripcion"><%= t.getDescripcion() != null ? t.getDescripcion() : "" %></textarea>
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Fecha de entrega</label>
                <input type="datetime-local" name="fecha_entrega" value="<%= fechaEdit %>">
            </div>
            <div class="form-group">
                <label>Prioridad</label>
                <select name="prioridad">
                    <option value="alta"  <%= "alta".equals(t.getPrioridad())  ? "selected" : "" %>>Alta</option>
                    <option value="media" <%= "media".equals(t.getPrioridad()) ? "selected" : "" %>>Media</option>
                    <option value="baja"  <%= "baja".equals(t.getPrioridad())  ? "selected" : "" %>>Baja</option>
                </select>
            </div>
            <div class="form-group">
                <label>Estado</label>
                <select name="estado">
                    <option value="pendiente"  <%= "pendiente".equals(t.getEstado())  ? "selected" : "" %>>Pendiente</option>
                    <option value="completada" <%= "completada".equals(t.getEstado()) ? "selected" : "" %>>Completada</option>
                </select>
            </div>
            <div class="form-group">
                <label>Materia</label>
                <select name="id_materia">
                    <option value="0">-- Sin materia --</option>
                    <% for (Materia m : materias) {
                           boolean sel = t.getId_materia() == m.getId_materia(); %>
                    <option value="<%= m.getId_materia() %>" <%= sel ? "selected" : "" %>><%= m.getNombre() %></option>
                    <% } %>
                </select>
            </div>
        </div>
        <div style="display:flex; gap:10px">
            <button type="submit" class="btn-primary">Actualizar Tarea</button>
            <a href="tareas.jsp" class="btn-secondary">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
