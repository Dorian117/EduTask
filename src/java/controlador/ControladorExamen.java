package controlador;

import modelo.Examen;
import modelo.ExamenDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/controladorExamen")
public class ControladorExamen extends HttpServlet {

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
            ExamenDAO dao = new ExamenDAO();
            int idusu     = dao.getIdUsuario(nUsuario);

            if ("crear".equals(accion)) {
                String titulo    = request.getParameter("titulo");
                String fechaStr  = request.getParameter("fecha_hora");
                if (titulo == null || titulo.trim().isEmpty()
                        || fechaStr == null || fechaStr.trim().isEmpty()) {
                    response.sendRedirect(ctx + "/examenes.jsp?error=Titulo+y+fecha+requeridos");
                    return;
                }
                Examen e = new Examen();
                e.setTitulo(titulo.trim());
                e.setDescripcion(nvl(request.getParameter("descripcion")));
                e.setFecha_hora(fechaStr.replace("T", " ") + ":00");
                e.setLugar(nvl(request.getParameter("lugar")));
                e.setId_materia(parseId(request.getParameter("id_materia")));
                e.setIdusu(idusu);
                dao.insertar(e);
                response.sendRedirect(ctx + "/examenes.jsp?msg=ok");

            } else if ("editar".equals(accion)) {
                String idStr    = request.getParameter("id");
                String titulo   = request.getParameter("titulo");
                String fechaStr = request.getParameter("fecha_hora");
                if (idStr == null || titulo == null || titulo.trim().isEmpty()
                        || fechaStr == null || fechaStr.trim().isEmpty()) {
                    response.sendRedirect(ctx + "/examenes.jsp?error=Datos+incompletos");
                    return;
                }
                Examen e = new Examen();
                e.setId_examen(Integer.parseInt(idStr));
                e.setTitulo(titulo.trim());
                e.setDescripcion(nvl(request.getParameter("descripcion")));
                e.setFecha_hora(fechaStr.replace("T", " ") + ":00");
                e.setLugar(nvl(request.getParameter("lugar")));
                e.setId_materia(parseId(request.getParameter("id_materia")));
                dao.actualizar(e);
                response.sendRedirect(ctx + "/examenes.jsp?msg=ok");

            } else if ("eliminar".equals(accion)) {
                String idStr = request.getParameter("id");
                if (idStr == null) {
                    response.sendRedirect(ctx + "/examenes.jsp?error=ID+no+proporcionado");
                    return;
                }
                dao.eliminar(Integer.parseInt(idStr));
                response.sendRedirect(ctx + "/examenes.jsp?msg=ok");

            } else {
                response.sendRedirect(ctx + "/examenes.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(ctx + "/examenes.jsp?error=Error+interno");
        }
    }

    private String nvl(String s) { return s != null ? s.trim() : ""; }
    private int parseId(String s) {
        try { int v = Integer.parseInt(s); return v > 0 ? v : 0; }
        catch (Exception e) { return 0; }
    }
}
