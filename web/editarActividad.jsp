<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.Conexion, java.sql.*" %>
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
    if (idParam == null) { response.sendRedirect("gestActividades.jsp"); return; }
    int id = Integer.parseInt(idParam);

    String nomActividad = "";
    String enlace       = "";

    Connection con = null; PreparedStatement stmt = null; ResultSet rs = null;
    try {
        con  = new Conexion().crearConexion();
        stmt = con.prepareStatement("SELECT * FROM actividades WHERE id_actividad = ?");
        stmt.setInt(1, id);
        rs = stmt.executeQuery();
        if (rs.next()) {
            nomActividad = rs.getString("nom_actividad");
            enlace       = rs.getString("enlace");
        } else {
            response.sendRedirect("gestActividades.jsp"); return;
        }
    } catch (Exception e) { e.printStackTrace(); }
    finally {
        if (rs   != null) try { rs.close();   } catch (Exception ig) {}
        if (stmt != null) try { stmt.close(); } catch (Exception ig) {}
        if (con  != null) try { con.close();  } catch (Exception ig) {}
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Actividad - EduTask</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: transparent; color: #e0e0e0; padding: 24px; }
        h2 { color: #00d4ff; font-size: 22px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #2a2a4a; }
        .card { background: #16213e; border-radius: 12px; padding: 20px; margin-bottom: 20px; box-shadow: 0 4px 20px rgba(0,212,255,0.1); }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #a0a0b0; font-size: 13px; margin-bottom: 5px; }
        input[type=text] { width: 100%; padding: 9px 12px; background: #1a1a2e; border: 1px solid #2a2a4a; border-radius: 8px; color: #e0e0e0; font-size: 14px; transition: border-color 0.3s; }
        input[type=text]:focus { outline: none; border-color: #00d4ff; }
        .btn-primary { padding: 9px 22px; background: #00d4ff; color: #0d0d0d; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 14px; transition: all 0.3s; }
        .btn-primary:hover { background: #0099cc; }
        .btn-secondary { padding: 9px 18px; background: #2a2a4a; color: #e0e0e0; border: none; border-radius: 8px; cursor: pointer; font-size: 14px; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-secondary:hover { background: #3a3a6a; }
    </style>
</head>
<body>
<h2>✏ Editar Actividad</h2>
<div class="card">
    <form action="controladorActividad?accion=actualizar" method="POST">
        <input type="hidden" name="id" value="<%= id %>">
        <div class="form-group">
            <label>Nombre de la actividad *</label>
            <input type="text" name="nom_actividad" maxlength="45" required value="<%= nomActividad %>">
        </div>
        <div class="form-group">
            <label>Enlace (archivo .jsp) *</label>
            <input type="text" name="enlace" maxlength="100" required value="<%= enlace %>">
        </div>
        <div style="display:flex; gap:10px; margin-top:8px">
            <button type="submit" class="btn-primary">Guardar Cambios</button>
            <a href="gestActividades.jsp" class="btn-secondary">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
