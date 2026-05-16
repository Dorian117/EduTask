package modelo;

import java.sql.*;
import java.util.*;

public class HorarioDAO {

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

    private Horario mapRow(ResultSet rs) throws Exception {
        Horario h = new Horario();
        h.setId_horario(rs.getInt("id_horario"));
        h.setDia_semana(rs.getString("dia_semana"));
        h.setHora_inicio(rs.getString("hora_inicio"));
        h.setHora_fin(rs.getString("hora_fin"));
        h.setAula(rs.getString("aula"));
        h.setId_materia(rs.getInt("id_materia"));
        h.setIdusu(rs.getInt("idusu"));
        try { h.setNombreMateria(rs.getString("nombre_materia")); } catch (Exception ignored) {}
        return h;
    }

    public List<Horario> listar(int idusu) throws Exception {
        List<Horario> lista = new ArrayList<>();
        String orden = "FIELD(dia_semana,'Lunes','Martes','Miercoles','Jueves','Viernes','Sabado','Domingo')";
        String sql = "SELECT h.*, m.nombre AS nombre_materia " +
                     "FROM horario h LEFT JOIN materias m ON h.id_materia = m.id_materia " +
                     "WHERE h.idusu = ? ORDER BY " + orden + ", h.hora_inicio ASC";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapRow(rs));
            }
        }
        return lista;
    }

    public Horario buscar(int id) throws Exception {
        String sql = "SELECT h.*, m.nombre AS nombre_materia " +
                     "FROM horario h LEFT JOIN materias m ON h.id_materia = m.id_materia " +
                     "WHERE h.id_horario = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public boolean insertar(Horario h) throws Exception {
        String sql = "INSERT INTO horario (dia_semana, hora_inicio, hora_fin, aula, id_materia, idusu) VALUES (?,?,?,?,?,?)";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, h.getDia_semana());
            ps.setString(2, h.getHora_inicio());
            ps.setString(3, h.getHora_fin());
            ps.setString(4, h.getAula());
            if (h.getId_materia() > 0) ps.setInt(5, h.getId_materia());
            else ps.setNull(5, Types.INTEGER);
            ps.setInt(6, h.getIdusu());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM horario WHERE id_horario = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
