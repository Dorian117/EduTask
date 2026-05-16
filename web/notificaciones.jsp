<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.NotificacionDAO, modelo.TareaDAO, modelo.Notificacion, java.util.List" %>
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

    TareaDAO        tDao  = new TareaDAO();
    NotificacionDAO nDao  = new NotificacionDAO();
    int idusu             = tDao.getIdUsuario(nUsuario);

    List<Notificacion> lista    = idusu > 0 ? nDao.listar(idusu) : new java.util.ArrayList<>();
    int noLeidas                = idusu > 0 ? nDao.contarNoLeidas(idusu) : 0;

    String msg = request.getParameter("msg");
    String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Notificaciones - EduTask</title>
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
        .msg-success { background: rgba(107,203,119,0.15); border: 1px solid #6bcb77; color: #6bcb77; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .msg-error   { background: rgba(255,71,87,0.15); border: 1px solid #ff4757; color: #ff4757; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; }
        .notif-item {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            padding: 14px 16px;
            border-bottom: 1px solid #2a2a4a;
            gap: 12px;
            transition: background 0.2s;
        }
        .notif-item:last-child { border-bottom: none; }
        .notif-item.no-leida { background: rgba(0,212,255,0.05); border-left: 3px solid #00d4ff; }
        .notif-item.leida    { opacity: 0.6; }
        .notif-contenido { flex: 1; }
        .notif-msg { font-size: 14px; color: #e0e0e0; margin-bottom: 4px; }
        .notif-fecha { font-size: 12px; color: #a0a0b0; }
        .notif-acciones { display: flex; gap: 6px; align-items: center; flex-shrink: 0; }
        .badge-nueva { display: inline-block; background: #00d4ff; color: #0d0d0d; font-size: 10px; font-weight: bold; padding: 1px 7px; border-radius: 10px; margin-right: 6px; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .count-badge { background: rgba(255,71,87,0.2); border: 1px solid #ff4757; color: #ff4757; padding: 3px 10px; border-radius: 20px; font-size: 13px; font-weight: bold; }
    </style>
</head>
<body>
<h2>🔔 Notificaciones</h2>

<% if ("ok".equals(msg)) { %><div class="msg-success">✅ Operación realizada correctamente</div><% } %>
<% if (err != null && !err.isEmpty()) { %><div class="msg-error">⚠ <%= err %></div><% } %>

<div class="card">
    <div class="top-bar">
        <span>
            <% if (noLeidas > 0) { %>
            <span class="count-badge"><%= noLeidas %> nueva(s)</span>
            <% } else { %>
            <span style="color:#a0a0b0; font-size:13px">No hay notificaciones nuevas</span>
            <% } %>
        </span>
        <% if (noLeidas > 0) { %>
        <a href="controladorNotificacion?accion=marcarTodas" class="btn-primary">✅ Marcar todas como leídas</a>
        <% } %>
    </div>

    <% if (lista.isEmpty()) { %>
    <p style="color:#a0a0b0; text-align:center; padding:30px">No tienes notificaciones.</p>
    <% } else {
        for (Notificacion n : lista) {
            String claseItem = n.isLeida() ? "leida" : "no-leida";
            String fecha = n.getFecha_creacion() != null ? n.getFecha_creacion().substring(0,16) : "";
    %>
    <div class="notif-item <%= claseItem %>">
        <div class="notif-contenido">
            <div class="notif-msg">
                <% if (!n.isLeida()) { %><span class="badge-nueva">NUEVA</span><% } %>
                <%= n.getMensaje() %>
            </div>
            <div class="notif-fecha"><%= fecha %></div>
        </div>
        <div class="notif-acciones">
            <% if (!n.isLeida()) { %>
            <a href="controladorNotificacion?accion=marcarLeida&id=<%= n.getId_notificacion() %>"
               class="btn-secondary" title="Marcar como leída">✓</a>
            <% } %>
            <a href="controladorNotificacion?accion=eliminar&id=<%= n.getId_notificacion() %>"
               class="btn-danger"
               onclick="return confirm('¿Eliminar esta notificación?')">🗑</a>
        </div>
    </div>
    <% } } %>
</div>
</body>
</html>
