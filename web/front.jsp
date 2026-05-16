<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.TareaDAO, modelo.ExamenDAO, modelo.Tarea, modelo.Examen, java.util.List" %>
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

    int pendientes = 0, vencidas = 0, completadas = 0, exProximos = 0;
    List<Tarea>  urgentes = new java.util.ArrayList<>();
    List<Examen> proximos = new java.util.ArrayList<>();

    try {
        TareaDAO  tDao  = new TareaDAO();
        ExamenDAO eDao  = new ExamenDAO();
        int idusu = tDao.getIdUsuario(nUsuario);
        if (idusu > 0) {
            pendientes  = tDao.contarPendientes(idusu);
            vencidas    = tDao.contarVencidas(idusu);
            completadas = tDao.contarCompletadas(idusu);
            exProximos  = eDao.contarProximos(idusu);
            urgentes    = tDao.listarUrgentes(idusu);
            proximos    = eDao.listarProximos(idusu);
        }
    } catch (Exception e) { /* tablas nuevas pueden no existir aún */ }

    // Obtener nombre desde sesión: la cpanel ya cargó los datos
    // Para front.jsp hacemos una consulta ligera solo para el saludo
    String nombre = nUsuario;
    try {
        modelo.Conexion cn = new modelo.Conexion();
        java.sql.Connection con = cn.crearConexion();
        java.sql.PreparedStatement ps = con.prepareStatement(
            "SELECT nombre, apellido FROM usuarios WHERE usuario = ?");
        ps.setString(1, nUsuario);
        java.sql.ResultSet rs = ps.executeQuery();
        if (rs.next()) nombre = rs.getString("nombre") + " " + rs.getString("apellido");
        rs.close(); ps.close(); con.close();
    } catch (Exception ignored) {}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EduTask - Dashboard</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #0d0d0d;
            color: #e0e0e0;
            padding: 28px;
            min-height: 100vh;
        }
        .welcome {
            margin-bottom: 28px;
        }
        .welcome h2 {
            color: #00d4ff;
            font-size: 24px;
            margin-bottom: 4px;
        }
        .welcome p { color: #a0a0b0; font-size: 14px; }

        /* STATS CARDS */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 16px;
            margin-bottom: 28px;
        }
        .stat-card {
            background: #16213e;
            border-radius: 14px;
            padding: 20px 22px;
            border: 1px solid #2a2a4a;
            box-shadow: 0 4px 20px rgba(0,212,255,0.07);
            display: flex;
            flex-direction: column;
            gap: 6px;
        }
        .stat-card .icon { font-size: 28px; }
        .stat-card .num  { font-size: 32px; font-weight: bold; color: #00d4ff; line-height: 1; }
        .stat-card .lbl  { font-size: 13px; color: #a0a0b0; }
        .stat-card.warn  .num { color: #ff4757; }
        .stat-card.ok    .num { color: #6bcb77; }
        .stat-card.exam  .num { color: #ffd93d; }

        /* TABLES */
        .section-title {
            color: #00d4ff;
            font-size: 17px;
            margin-bottom: 14px;
            padding-bottom: 8px;
            border-bottom: 1px solid #2a2a4a;
        }
        .card {
            background: #16213e;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 22px;
            border: 1px solid #2a2a4a;
            box-shadow: 0 4px 20px rgba(0,212,255,0.07);
        }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th {
            background: #1a1a2e;
            color: #00d4ff;
            padding: 10px 12px;
            text-align: left;
            border-bottom: 2px solid #2a2a4a;
        }
        td {
            padding: 10px 12px;
            border-bottom: 1px solid #2a2a4a;
            color: #e0e0e0;
        }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: rgba(0,212,255,0.04); }
        .badge {
            display: inline-block;
            padding: 2px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }
        .badge-alta    { background: rgba(255,71,87,0.2);   color: #ff4757; border: 1px solid #ff4757; }
        .badge-media   { background: rgba(255,217,61,0.2);  color: #ffd93d; border: 1px solid #ffd93d; }
        .badge-baja    { background: rgba(107,203,119,0.2); color: #6bcb77; border: 1px solid #6bcb77; }
        .empty-msg { color: #a0a0b0; font-size: 14px; text-align: center; padding: 16px 0; }

        .two-col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }
        @media (max-width: 720px) { .two-col { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<div class="welcome">
    <h2>¡Hola, <%= nombre %>! 👋</h2>
    <p>Aquí está el resumen de tu actividad académica</p>
</div>

<!-- ESTADÍSTICAS -->
<div class="stats-grid">
    <div class="stat-card">
        <span class="icon">📝</span>
        <span class="num"><%= pendientes %></span>
        <span class="lbl">Tareas pendientes</span>
    </div>
    <div class="stat-card exam">
        <span class="icon">📅</span>
        <span class="num"><%= exProximos %></span>
        <span class="lbl">Exámenes próximos</span>
    </div>
    <div class="stat-card warn">
        <span class="icon">⏰</span>
        <span class="num"><%= vencidas %></span>
        <span class="lbl">Tareas vencidas</span>
    </div>
    <div class="stat-card ok">
        <span class="icon">✅</span>
        <span class="num"><%= completadas %></span>
        <span class="lbl">Tareas completadas</span>
    </div>
</div>

<!-- TABLAS -->
<div class="two-col">

    <!-- Tareas urgentes -->
    <div class="card">
        <div class="section-title">⚡ Tareas más urgentes</div>
        <% if (urgentes.isEmpty()) { %>
        <p class="empty-msg">No hay tareas pendientes</p>
        <% } else { %>
        <table>
            <thead>
                <tr>
                    <th>Tarea</th>
                    <th>Vence</th>
                    <th>Prioridad</th>
                </tr>
            </thead>
            <tbody>
                <% for (Tarea t : urgentes) {
                       String fecha = t.getFecha_entrega() != null ? t.getFecha_entrega().substring(0,16) : "—";
                       String prio  = t.getPrioridad() != null ? t.getPrioridad() : "media";
                %>
                <tr>
                    <td><%= t.getTitulo() %></td>
                    <td style="white-space:nowrap"><%= fecha %></td>
                    <td><span class="badge badge-<%= prio %>"><%= prio.toUpperCase() %></span></td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } %>
    </div>

    <!-- Exámenes próximos -->
    <div class="card">
        <div class="section-title">📋 Próximos exámenes</div>
        <% if (proximos.isEmpty()) { %>
        <p class="empty-msg">No hay exámenes registrados</p>
        <% } else { %>
        <table>
            <thead>
                <tr>
                    <th>Examen</th>
                    <th>Fecha</th>
                    <th>Lugar</th>
                </tr>
            </thead>
            <tbody>
                <% for (Examen ex : proximos) {
                       String fecha = ex.getFecha_hora() != null ? ex.getFecha_hora().substring(0,16) : "—";
                %>
                <tr>
                    <td><%= ex.getTitulo() %></td>
                    <td style="white-space:nowrap"><%= fecha %></td>
                    <td><%= ex.getLugar() != null ? ex.getLugar() : "—" %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } %>
    </div>

</div>
</body>
</html>
