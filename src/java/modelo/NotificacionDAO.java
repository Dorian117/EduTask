package modelo;

import java.sql.*;
import java.util.*;

public class NotificacionDAO {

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

    private Notificacion mapRow(ResultSet rs) throws Exception {
        Notificacion n = new Notificacion();
        n.setId_notificacion(rs.getInt("id_notificacion"));
        n.setMensaje(rs.getString("mensaje"));
        n.setLeida(rs.getInt("leida") == 1);
        n.setFecha_creacion(rs.getString("fecha_creacion"));
        n.setIdusu(rs.getInt("idusu"));
        return n;
    }

    public List<Notificacion> listar(int idusu) throws Exception {
        List<Notificacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM notificaciones WHERE idusu = ? ORDER BY fecha_creacion DESC";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapRow(rs));
            }
        }
        return lista;
    }

    public int contarNoLeidas(int idusu) throws Exception {
        String sql = "SELECT COUNT(*) FROM notificaciones WHERE idusu=? AND leida=0";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public boolean marcarLeida(int id) throws Exception {
        String sql = "UPDATE notificaciones SET leida=1 WHERE id_notificacion=?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean marcarTodasLeidas(int idusu) throws Exception {
        String sql = "UPDATE notificaciones SET leida=1 WHERE idusu=?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            return ps.executeUpdate() >= 0;
        }
    }

    public boolean insertar(Notificacion n) throws Exception {
        String sql = "INSERT INTO notificaciones (mensaje, idusu) VALUES (?,?)";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, n.getMensaje());
            ps.setInt(2, n.getIdusu());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM notificaciones WHERE id_notificacion=?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
