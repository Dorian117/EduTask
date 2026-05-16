package controlador;

import modelo.Tarea;
import modelo.TareaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/controladorTarea")
public class ControladorTarea extends HttpServlet {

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
            TareaDAO dao  = new TareaDAO();
            int idusu     = dao.getIdUsuario(nUsuario);

            if ("crear".equals(accion)) {
                String titulo = request.getParameter("titulo");
                if (titulo == null || titulo.trim().isEmpty()) {
                    response.sendRedirect(ctx + "/tareas.jsp?error=Titulo+requerido");
                    return;
                }
                String fechaStr   = request.getParameter("fecha_entrega");
                String idMatStr   = request.getParameter("id_materia");
                Tarea t = new Tarea();
                t.setTitulo(titulo.trim());
                t.setDescripcion(nvl(request.getParameter("descripcion")));
                t.setFecha_entrega(fechaStr != null && !fechaStr.isEmpty()
                                   ? fechaStr.replace("T", " ") + ":00" : null);
                t.setPrioridad(nvl(request.getParameter("prioridad"), "media"));
                t.setEstado(nvl(request.getParameter("estado"), "pendiente"));
                t.setId_materia(parseId(idMatStr));
                t.setIdusu(idusu);
                dao.insertar(t);
                response.sendRedirect(ctx + "/tareas.jsp?msg=ok");
                
                

            } else if ("editar".equals(accion)) {
                String idStr  = request.getParameter("id");
                String titulo = request.getParameter("titulo");
                if (idStr == null || titulo == null || titulo.trim().isEmpty()) {
                    response.sendRedirect(ctx + "/tareas.jsp?error=Datos+incompletos");
                    return;
                }
                String fechaStr = request.getParameter("fecha_entrega");
                String idMatStr = request.getParameter("id_materia");
                Tarea t = new Tarea();
                t.setId_tarea(Integer.parseInt(idStr));
                t.setTitulo(titulo.trim());
                t.setDescripcion(nvl(request.getParameter("descripcion")));
                t.setFecha_entrega(fechaStr != null && !fechaStr.isEmpty()
                                   ? fechaStr.replace("T", " ") + ":00" : null);
                t.setPrioridad(nvl(request.getParameter("prioridad"), "media"));
                t.setEstado(nvl(request.getParameter("estado"), "pendiente"));
                t.setId_materia(parseId(idMatStr));
                dao.actualizar(t);
                response.sendRedirect(ctx + "/tareas.jsp?msg=ok");

            } else if ("eliminar".equals(accion)) {
                String idStr = request.getParameter("id");
                if (idStr == null) {
                    response.sendRedirect(ctx + "/tareas.jsp?error=ID+no+proporcionado");
                    return;
                }
                dao.eliminar(Integer.parseInt(idStr));
                response.sendRedirect(ctx + "/tareas.jsp?msg=ok");

            } else {
                response.sendRedirect(ctx + "/tareas.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(ctx + "/tareas.jsp?error=Error+interno");
        }
    }

    private String nvl(String s) { return s != null ? s.trim() : ""; }
    private String nvl(String s, String def) {
        return (s != null && !s.trim().isEmpty()) ? s.trim() : def;
    }
    private int parseId(String s) {
        try { int v = Integer.parseInt(s); return v > 0 ? v : 0; }
        catch (Exception e) { return 0; }
    }
}
