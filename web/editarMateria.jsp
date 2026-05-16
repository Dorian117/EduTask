<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.MateriaDAO, modelo.TareaDAO, modelo.Materia" %>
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
    if (idParam == null) { response.sendRedirect("materias.jsp"); return; }

    MateriaDAO dao = new MateriaDAO();
    Materia m = dao.buscar(Integer.parseInt(idParam));
    if (m == null) { response.sendRedirect("materias.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Materia - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text], input[type=color], textarea {
            width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a;
            border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s;
        }
        input[type=color] { height: 40px; padding: 4px 8px; cursor: pointer; }
        textarea { resize: vertical; min-height: 80px; }
        input:focus, textarea:focus { outline: none; border-color: #00d4ff; }
        .form-row { display: grid; grid-template-columns: 1fr 120px; gap: 14px; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-secondary { padding: 9px 18px; background: #2a2a4a; color: #e0e0e0; border: none; border-radius: 8px; cursor: pointer; font-size: 14px; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-secondary:hover { background: #3a3a6a; }
    </style>
</head>
<body>
<h2>✏ Editar Materia</h2>
<div class="card">
    <form action="controladorMateria" method="POST">
        <input type="hidden" name="accion" value="editar">
        <input type="hidden" name="id" value="<%= m.getId_materia() %>">
        <div class="form-row">
            <div class="form-group">
                <label>Nombre *</label>
                <input type="text" name="nombre" value="<%= m.getNombre() %>" required maxlength="60">
            </div>
            <div class="form-group">
                <label>Color</label>
                <input type="color" name="color" value="<%= m.getColor() != null ? m.getColor() : "#00d4ff" %>">
            </div>
        </div>
        <div class="form-group">
            <label>Descripción</label>
            <textarea name="descripcion"><%= m.getDescripcion() != null ? m.getDescripcion() : "" %></textarea>
        </div>
        <div style="display:flex; gap:10px">
            <button type="submit" class="btn-primary">Actualizar Materia</button>
            <a href="materias.jsp" class="btn-secondary">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
