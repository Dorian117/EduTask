package modelo;

import java.sql.*;
import java.util.*;

public class TareaDAO {

    public int getIdUsuario(String nUsuario) throws Exception {
        String sql = "SELECT idusu FROM usuarios WHERE usuario = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt("idusu") : -1;
            }
        }
    }

    private Tarea mapRow(ResultSet rs) throws Exception {
        Tarea t = new Tarea();
        t.setId_tarea(rs.getInt("id_tarea"));
        t.setTitulo(rs.getString("titulo"));
        t.setDescripcion(rs.getString("descripcion"));
        t.setFecha_entrega(rs.getString("fecha_entrega"));
        t.setPrioridad(rs.getString("prioridad"));
        t.setEstado(rs.getString("estado"));
        t.setId_materia(rs.getInt("id_materia"));
        t.setIdusu(rs.getInt("idusu"));
        try { t.setNombreMateria(rs.getString("nombre_materia")); } catch (Exception ignored) {}
        return t;
    }

    public List<Tarea> listar(int idusu) throws Exception {
        List<Tarea> lista = new ArrayList<>();
        String sql = "SELECT t.*, m.nombre AS nombre_materia " +
                     "FROM tareas t LEFT JOIN materias m ON t.id_materia = m.id_materia " +
                     "WHERE t.idusu = ? ORDER BY t.fecha_entrega ASC";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapRow(rs));
            }
        }
        return lista;
    }

    public List<Tarea> listarUrgentes(int idusu) throws Exception {
        List<Tarea> lista = new ArrayList<>();
        String sql = "SELECT t.*, m.nombre AS nombre_materia " +
                     "FROM tareas t LEFT JOIN materias m ON t.id_materia = m.id_materia " +
                     "WHERE t.idusu = ? AND t.estado = 'pendiente' " +
                     "ORDER BY t.fecha_entrega ASC LIMIT 5";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapRow(rs));
            }
        }
        return lista;
    }

    public int contarPendientes(int idusu) throws Exception {
        String sql = "SELECT COUNT(*) FROM tareas WHERE idusu=? AND estado='pendiente' AND (fecha_entrega IS NULL OR fecha_entrega >= NOW())";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public int contarVencidas(int idusu) throws Exception {
        String sql = "SELECT COUNT(*) FROM tareas WHERE idusu=? AND estado='pendiente' AND fecha_entrega < NOW()";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public int contarCompletadas(int idusu) throws Exception {
        String sql = "SELECT COUNT(*) FROM tareas WHERE idusu=? AND estado='completada'";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public Tarea buscar(int id) throws Exception {
        String sql = "SELECT t.*, m.nombre AS nombre_materia " +
                     "FROM tareas t LEFT JOIN materias m ON t.id_materia = m.id_materia " +
                     "WHERE t.id_tarea = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public boolean insertar(Tarea t) throws Exception {
        String sql = "INSERT INTO tareas (titulo, descripcion, fecha_entrega, prioridad, estado, id_materia, idusu) VALUES (?,?,?,?,?,?,?)";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, t.getTitulo());
            ps.setString(2, t.getDescripcion());
            ps.setString(3, t.getFecha_entrega());
            ps.setString(4, t.getPrioridad());
            ps.setString(5, t.getEstado());
            if (t.getId_materia() > 0) ps.setInt(6, t.getId_materia());
            else ps.setNull(6, Types.INTEGER);
            ps.setInt(7, t.getIdusu());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizar(Tarea t) throws Exception {
        String sql = "UPDATE tareas SET titulo=?, descripcion=?, fecha_entrega=?, prioridad=?, estado=?, id_materia=? WHERE id_tarea=?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, t.getTitulo());
            ps.setString(2, t.getDescripcion());
            ps.setString(3, t.getFecha_entrega());
            ps.setString(4, t.getPrioridad());
            ps.setString(5, t.getEstado());
            if (t.getId_materia() > 0) ps.setInt(6, t.getId_materia());
            else ps.setNull(6, Types.INTEGER);
            ps.setInt(7, t.getId_tarea());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM tareas WHERE id_tarea = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
