package modelo;

import java.sql.*;
import java.util.*;

public class ExamenDAO {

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

    private Examen mapRow(ResultSet rs) throws Exception {
        Examen e = new Examen();
        e.setId_examen(rs.getInt("id_examen"));
        e.setTitulo(rs.getString("titulo"));
        e.setDescripcion(rs.getString("descripcion"));
        e.setFecha_hora(rs.getString("fecha_hora"));
        e.setLugar(rs.getString("lugar"));
        e.setId_materia(rs.getInt("id_materia"));
        e.setIdusu(rs.getInt("idusu"));
        try { e.setNombreMateria(rs.getString("nombre_materia")); } catch (Exception ignored) {}
        return e;
    }

    public List<Examen> listar(int idusu) throws Exception {
        List<Examen> lista = new ArrayList<>();
        String sql = "SELECT ex.*, m.nombre AS nombre_materia " +
                     "FROM examenes ex LEFT JOIN materias m ON ex.id_materia = m.id_materia " +
                     "WHERE ex.idusu = ? ORDER BY ex.fecha_hora ASC";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapRow(rs));
            }
        }
        return lista;
    }

    public List<Examen> listarProximos(int idusu) throws Exception {
        List<Examen> lista = new ArrayList<>();
        String sql = "SELECT ex.*, m.nombre AS nombre_materia " +
                     "FROM examenes ex LEFT JOIN materias m ON ex.id_materia = m.id_materia " +
                     "WHERE ex.idusu = ? AND ex.fecha_hora >= NOW() " +
                     "ORDER BY ex.fecha_hora ASC LIMIT 3";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapRow(rs));
            }
        }
        return lista;
    }

    public int contarProximos(int idusu) throws Exception {
        String sql = "SELECT COUNT(*) FROM examenes WHERE idusu=? AND fecha_hora >= NOW()";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public Examen buscar(int id) throws Exception {
        String sql = "SELECT ex.*, m.nombre AS nombre_materia " +
                     "FROM examenes ex LEFT JOIN materias m ON ex.id_materia = m.id_materia " +
                     "WHERE ex.id_examen = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public boolean insertar(Examen e) throws Exception {
        String sql = "INSERT INTO examenes (titulo, descripcion, fecha_hora, lugar, id_materia, idusu) VALUES (?,?,?,?,?,?)";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, e.getTitulo());
            ps.setString(2, e.getDescripcion());
            ps.setString(3, e.getFecha_hora());
            ps.setString(4, e.getLugar());
            if (e.getId_materia() > 0) ps.setInt(5, e.getId_materia());
            else ps.setNull(5, Types.INTEGER);
            ps.setInt(6, e.getIdusu());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizar(Examen e) throws Exception {
        String sql = "UPDATE examenes SET titulo=?, descripcion=?, fecha_hora=?, lugar=?, id_materia=? WHERE id_examen=?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, e.getTitulo());
            ps.setString(2, e.getDescripcion());
            ps.setString(3, e.getFecha_hora());
            ps.setString(4, e.getLugar());
            if (e.getId_materia() > 0) ps.setInt(5, e.getId_materia());
            else ps.setNull(5, Types.INTEGER);
            ps.setInt(6, e.getId_examen());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM examenes WHERE id_examen = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
