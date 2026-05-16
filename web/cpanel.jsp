<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="modelo.Conexion, modelo.NotificacionDAO, modelo.TareaDAO, java.sql.*" %>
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

    Connection con = null;
    Statement  stmt = null;
    ResultSet  rs   = null;
    String nombre   = "";
    String apellido = "";
    String perfil   = "";

    try {
        Conexion cn = new Conexion();
        con  = cn.crearConexion();
        stmt = con.createStatement();
        rs   = stmt.executeQuery(
            "SELECT u.nombre, u.apellido, p.perfil " +
            "FROM usuarios u JOIN perfiles p ON u.id_perfil = p.id_perfil " +
            "WHERE u.usuario = '" + nUsuario + "'"
        );
        if (rs.next()) {
            nombre   = rs.getString("nombre");
            apellido = rs.getString("apellido");
            perfil   = rs.getString("perfil");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs   != null) try { rs.close();   } catch (Exception ignored) {}
        if (stmt != null) try { stmt.close(); } catch (Exception ignored) {}
        if (con  != null) try { con.close();  } catch (Exception ignored) {}
    }

    // Notificaciones no leídas
    int noLeidas = 0;
    try {
        NotificacionDAO nDao = new NotificacionDAO();
        int idusu = nDao.getIdUsuario(nUsuario);
        if (idusu > 0) noLeidas = nDao.contarNoLeidas(idusu);
    } catch (Exception e) { /* tabla puede no existir aún */ }

    // Menú dinámico
    Connection con2  = null;
    Statement  stmt2 = null;
    ResultSet  rs2   = null;
    StringBuilder menuHtml = new StringBuilder();
    try {
        Conexion cn2 = new Conexion();
        con2  = cn2.crearConexion();
        stmt2 = con2.createStatement();
        rs2   = stmt2.executeQuery(
            "SELECT actividades.nom_actividad AS actividad, " +
            "       actividades.id_actividad  AS idAct, " +
            "       actividades.enlace        AS enlace " +
            "FROM usuarios, actividades, gesactividad, perfiles " +
            "WHERE gesactividad.id_actividad = actividades.id_actividad " +
            "  AND gesactividad.id_perfil    = perfiles.id_perfil " +
            "  AND usuarios.id_perfil        = perfiles.id_perfil " +
            "  AND usuarios.usuario          = '" + nUsuario + "'"
        );
        while (rs2.next()) {
            String act    = rs2.getString("actividad");
            String enlace = rs2.getString("enlace");
            int    idAct  = rs2.getInt("idAct");
            menuHtml.append("<li><a href=\"").append(enlace)
                    .append("?id=").append(idAct)
                    .append("\" target=\"marco\">").append(act).append("</a></li>");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs2   != null) try { rs2.close();   } catch (Exception ignored) {}
        if (stmt2 != null) try { stmt2.close(); } catch (Exception ignored) {}
        if (con2  != null) try { con2.close();  } catch (Exception ignored) {}
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduTask - Panel Principal</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #0d0d0d;
            color: #e0e0e0;
            overflow: hidden;
        }

        /* ── HEADER ── */
        #header {
            position: fixed;
            top: 0; left: 0; right: 0;
            height: 60px;
            background: #1a1a2e;
            border-bottom: 1px solid #2a2a4a;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
            z-index: 100;
            box-shadow: 0 2px 10px rgba(0,0,0,0.4);
        }
        .header-left {
            font-size: 22px;
            font-weight: bold;
            color: #00d4ff;
            letter-spacing: 2px;
            text-shadow: 0 0 12px rgba(0,212,255,0.4);
        }
        .header-center {
            text-align: center;
            font-size: 14px;
            color: #a0a0b0;
        }
        .header-center strong { color: #e0e0e0; font-size: 15px; }
        .header-right {
            display: flex;
            align-items: center;
            gap: 14px;
        }
        .badge-rol {
            background: rgba(0,212,255,0.15);
            border: 1px solid rgba(0,212,255,0.4);
            color: #00d4ff;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }
        .notif-btn {
            position: relative;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 22px;
            color: #a0a0b0;
            text-decoration: none;
            transition: color 0.2s;
        }
        .notif-btn:hover { color: #00d4ff; }
        .notif-count {
            position: absolute;
            top: -4px; right: -6px;
            background: #ff4757;
            color: #fff;
            font-size: 10px;
            font-weight: bold;
            padding: 1px 5px;
            border-radius: 10px;
            min-width: 16px;
            text-align: center;
        }
        .btn-logout {
            padding: 7px 16px;
            background: rgba(255,71,87,0.15);
            border: 1px solid #ff4757;
            color: #ff4757;
            border-radius: 8px;
            text-decoration: none;
            font-size: 13px;
            font-weight: bold;
            transition: all 0.3s ease;
            white-space: nowrap;
        }
        .btn-logout:hover {
            background: #ff4757;
            color: #fff;
        }

        /* ── SIDEBAR ── */
        #sidebar {
            position: fixed;
            top: 60px; left: 0; bottom: 0;
            width: 240px;
            background: #1a1a2e;
            border-right: 1px solid #2a2a4a;
            overflow-y: auto;
            z-index: 90;
            padding-top: 10px;
        }
        .sidebar-title {
            padding: 12px 20px 8px;
            font-size: 12px;
            font-weight: bold;
            color: #a0a0b0;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }
        #sidebar ul {
            list-style: none;
            padding: 0;
        }
        #sidebar ul li a {
            display: block;
            padding: 11px 20px;
            color: #c0c0d0;
            text-decoration: none;
            font-size: 14px;
            border-left: 3px solid transparent;
            transition: all 0.2s ease;
        }
        #sidebar ul li a:hover {
            background: rgba(0,212,255,0.08);
            border-left-color: #00d4ff;
            color: #00d4ff;
        }
        .sidebar-divider {
            height: 1px;
            background: #2a2a4a;
            margin: 8px 16px;
        }

        /* ── CONTENT ── */
        #content {
            position: fixed;
            top: 60px;
            left: 240px;
            right: 0;
            bottom: 0;
        }
        #content iframe {
            width: 100%;
            height: 100%;
            border: none;
            background: #0d0d0d;
        }
    </style>
</head>
<body>

<!-- HEADER -->
<div id="header">
    <div class="header-left">📚 EduTask</div>
    <div class="header-center">
        Bienvenido,&nbsp;<strong><%= nombre %> <%= apellido %></strong>
    </div>
    <div class="header-right">
        <span class="badge-rol">👤 <%= perfil %></span>
        <a class="notif-btn" href="notificaciones.jsp" target="marco" title="Notificaciones">
            🔔
            <% if (noLeidas > 0) { %>
            <span class="notif-count"><%= noLeidas %></span>
            <% } %>
        </a>
        <a class="btn-logout" href="cerrarSesion">🚪 Cerrar sesión</a>
    </div>
</div>

<!-- SIDEBAR -->
<div id="sidebar">
    <div class="sidebar-title">📋 Menú</div>
    <ul>
        <%= menuHtml.toString() %>
    </ul>
</div>

<!-- AREA DE CONTENIDO -->
<div id="content">
    <iframe name="marco" src="front.jsp"></iframe>
</div>

</body>
</html>
