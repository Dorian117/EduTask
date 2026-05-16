<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduTask - Iniciar Sesión</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: radial-gradient(ellipse at center, #0d1b3e 0%, #0d0d0d 70%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #e0e0e0;
        }
        .login-wrap {
            width: 100%;
            max-width: 400px;
            padding: 20px;
        }
        .login-card {
            background: rgba(22, 33, 62, 0.9);
            backdrop-filter: blur(10px);
            border: 1px solid #2a2a4a;
            border-radius: 18px;
            padding: 40px 36px 36px;
            box-shadow: 0 8px 40px rgba(0, 212, 255, 0.15);
        }
        .logo {
            text-align: center;
            margin-bottom: 6px;
        }
        .logo h1 {
            font-size: 38px;
            color: #00d4ff;
            letter-spacing: 3px;
            text-shadow: 0 0 20px rgba(0,212,255,0.5);
        }
        .logo .icon { font-size: 44px; display: block; margin-bottom: 6px; }
        .subtitulo {
            text-align: center;
            color: #a0a0b0;
            font-size: 14px;
            margin-bottom: 32px;
            letter-spacing: 1px;
        }
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            color: #a0a0b0;
            font-size: 13px;
            margin-bottom: 6px;
        }
        .form-group input {
            width: 100%;
            padding: 11px 14px;
            background: #1a1a2e;
            border: 1px solid #2a2a4a;
            border-radius: 9px;
            color: #e0e0e0;
            font-size: 15px;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }
        .form-group input:focus {
            outline: none;
            border-color: #00d4ff;
            box-shadow: 0 0 0 3px rgba(0,212,255,0.1);
        }
        .btn-login {
            width: 100%;
            padding: 13px;
            background: #00d4ff;
            color: #0d0d0d;
            border: none;
            border-radius: 9px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            letter-spacing: 1px;
            margin-top: 8px;
            transition: all 0.3s ease;
        }
        .btn-login:hover {
            background: #0099cc;
            box-shadow: 0 0 20px rgba(0,212,255,0.4);
        }
        .msg-error {
            background: rgba(255,71,87,0.15);
            border: 1px solid #ff4757;
            color: #ff4757;
            padding: 10px 14px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-size: 14px;
            text-align: center;
        }
        .footer-txt {
            text-align: center;
            color: #3a3a5a;
            font-size: 12px;
            margin-top: 28px;
        }
    </style>
</head>
<body>
    <div class="login-wrap">
        <div class="login-card">
            <div class="logo">
                <span class="icon">📚</span>
                <h1>EduTask</h1>
            </div>
            <p class="subtitulo">Organizador Académico</p>

            <% if (error != null && !error.isEmpty()) { %>
            <div class="msg-error"><%= error %></div>
            <% } %>

            <form action="ctrolValidar" method="POST">
                <div class="form-group">
                    <label for="cusuario">Usuario</label>
                    <input type="text" id="cusuario" name="cusuario"
                           placeholder="Ingresa tu usuario" autocomplete="username" required>
                </div>
                <div class="form-group">
                    <label for="cclave">Contraseña</label>
                    <input type="password" id="cclave" name="cclave"
                           placeholder="Ingresa tu contraseña" autocomplete="current-password" required>
                </div>
                <input type="submit" class="btn-login" name="accion" value="Ingresar">
            </form>
        </div>
        <p class="footer-txt">EduTask &copy; 2026 &mdash; Sistema de Gestión Académica</p>
    </div>
</body>
</html>
