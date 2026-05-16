package controlador;

import modelo.NotificacionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/controladorNotificacion")
public class ControladorNotificacion extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);
        if (sesion == null || sesion.getAttribute("nUsuario") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        String nUsuario = (String) sesion.getAttribute("nUsuario");
        String accion   = request.getParameter("accion");
        String ctx      = request.getContextPath();

        try {
            NotificacionDAO dao = new NotificacionDAO();
            int idusu = dao.getIdUsuario(nUsuario);

            if ("marcarLeida".equals(accion)) {
                String idStr = request.getParameter("id");
                if (idStr != null) dao.marcarLeida(Integer.parseInt(idStr));
                response.sendRedirect(ctx + "/notificaciones.jsp?msg=ok");

            } else if ("marcarTodas".equals(accion)) {
                dao.marcarTodasLeidas(idusu);
                response.sendRedirect(ctx + "/notificaciones.jsp?msg=ok");

            } else if ("eliminar".equals(accion)) {
                String idStr = request.getParameter("id");
                if (idStr == null) {
                    response.sendRedirect(ctx + "/notificaciones.jsp?error=ID+no+proporcionado");
                    return;
                }
                dao.eliminar(Integer.parseInt(idStr));
                response.sendRedirect(ctx + "/notificaciones.jsp?msg=ok");

            } else {
                response.sendRedirect(ctx + "/notificaciones.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(ctx + "/notificaciones.jsp?error=Error+interno");
        }
    }
}
