package controlador;

import modelo.Horario;
import modelo.HorarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/controladorHorario")
public class ControladorHorario extends HttpServlet {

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
            HorarioDAO dao = new HorarioDAO();
            int idusu      = dao.getIdUsuario(nUsuario);

            if ("crear".equals(accion)) {
                String dia   = request.getParameter("dia_semana");
                String hiStr = request.getParameter("hora_inicio");
                String hfStr = request.getParameter("hora_fin");
                if (dia == null || dia.trim().isEmpty()
                        || hiStr == null || hiStr.trim().isEmpty()
                        || hfStr == null || hfStr.trim().isEmpty()) {
                    response.sendRedirect(ctx + "/horario.jsp?error=Dia+y+horas+requeridos");
                    return;
                }
                Horario h = new Horario();
                h.setDia_semana(dia.trim());
                h.setHora_inicio(hiStr.trim());
                h.setHora_fin(hfStr.trim());
                h.setAula(nvl(request.getParameter("aula")));
                h.setId_materia(parseId(request.getParameter("id_materia")));
                h.setIdusu(idusu);
                dao.insertar(h);
                response.sendRedirect(ctx + "/horario.jsp?msg=ok");

            } else if ("eliminar".equals(accion)) {
                String idStr = request.getParameter("id");
                if (idStr == null) {
                    response.sendRedirect(ctx + "/horario.jsp?error=ID+no+proporcionado");
                    return;
                }
                dao.eliminar(Integer.parseInt(idStr));
                response.sendRedirect(ctx + "/horario.jsp?msg=ok");

            } else {
                response.sendRedirect(ctx + "/horario.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(ctx + "/horario.jsp?error=Error+interno");
        }
    }

    private String nvl(String s) { return s != null ? s.trim() : ""; }
    private int parseId(String s) {
        try { int v = Integer.parseInt(s); return v > 0 ? v : 0; }
        catch (Exception e) { return 0; }
    }
}
