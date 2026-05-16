package controlador;

import modelo.Materia;
import modelo.MateriaDAO;
import modelo.TareaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/controladorMateria")
public class ControladorMateria extends HttpServlet {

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
            MateriaDAO dao  = new MateriaDAO();
            TareaDAO   tDao = new TareaDAO();
            int idusu       = tDao.getIdUsuario(nUsuario);

            if ("crear".equals(accion)) {
                String nombre = request.getParameter("nombre");
                String desc   = request.getParameter("descripcion");
                String color  = request.getParameter("color");
                if (nombre == null || nombre.trim().isEmpty()) {
                    response.sendRedirect(ctx + "/materias.jsp?error=Nombre+requerido");
                    return;
                }
                Materia m = new Materia();
                m.setNombre(nombre.trim());
                m.setDescripcion(desc != null ? desc.trim() : "");
                m.setColor(color != null && !color.trim().isEmpty() ? color.trim() : "#00d4ff");
                m.setIdusu(idusu);
                dao.insertar(m);
                response.sendRedirect(ctx + "/materias.jsp?msg=ok");

            } else if ("editar".equals(accion)) {
                String idStr  = request.getParameter("id");
                String nombre = request.getParameter("nombre");
                String desc   = request.getParameter("descripcion");
                String color  = request.getParameter("color");
                if (idStr == null || nombre == null || nombre.trim().isEmpty()) {
                    response.sendRedirect(ctx + "/materias.jsp?error=Datos+incompletos");
                    return;
                }
                Materia m = new Materia();
                m.setId_materia(Integer.parseInt(idStr));
                m.setNombre(nombre.trim());
                m.setDescripcion(desc != null ? desc.trim() : "");
                m.setColor(color != null && !color.trim().isEmpty() ? color.trim() : "#00d4ff");
                dao.actualizar(m);
                response.sendRedirect(ctx + "/materias.jsp?msg=ok");

            } else if ("eliminar".equals(accion)) {
                String idStr = request.getParameter("id");
                if (idStr == null) {
                    response.sendRedirect(ctx + "/materias.jsp?error=ID+no+proporcionado");
                    return;
                }
                dao.eliminar(Integer.parseInt(idStr));
                response.sendRedirect(ctx + "/materias.jsp?msg=ok");

            } else {
                response.sendRedirect(ctx + "/materias.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(ctx + "/materias.jsp?error=Error+interno");
        }
    }
}
