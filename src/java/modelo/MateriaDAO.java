package modelo;

import java.sql.*;
import java.util.*;

public class MateriaDAO {

    private int getIdUsuario(String nUsuario) throws Exception {
        String sql = "SELECT idusu FROM usuarios WHERE usuario = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt("idusu") : -1;
            }
        }
    }

    public List<Materia> listar(int idusu) throws Exception {
        List<Materia> lista = new ArrayList<>();
        String sql = "SELECT * FROM materias WHERE idusu = ? ORDER BY nombre";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idusu);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Materia m = new Materia();
                    m.setId_materia(rs.getInt("id_materia"));
                    m.setNombre(rs.getString("nombre"));
                    m.setDescripcion(rs.getString("descripcion"));
                    m.setColor(rs.getString("color"));
                    m.setIdusu(rs.getInt("idusu"));
                    lista.add(m);
                }
            }
        }
        return lista;
    }

    public List<Materia> listarPorUsuario(String nUsuario) throws Exception {
        int idusu = getIdUsuario(nUsuario);
        return idusu > 0 ? listar(idusu) : new ArrayList<>();
    }

    public Materia buscar(int id) throws Exception {
        String sql = "SELECT * FROM materias WHERE id_materia = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Materia m = new Materia();
                    m.setId_materia(rs.getInt("id_materia"));
                    m.setNombre(rs.getString("nombre"));
                    m.setDescripcion(rs.getString("descripcion"));
                    m.setColor(rs.getString("color"));
                    m.setIdusu(rs.getInt("idusu"));
                    return m;
                }
            }
        }
        return null;
    }

    public boolean insertar(Materia m) throws Exception {
        String sql = "INSERT INTO materias (nombre, descripcion, color, idusu) VALUES (?,?,?,?)";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, m.getNombre());
            ps.setString(2, m.getDescripcion());
            ps.setString(3, m.getColor());
            ps.setInt(4, m.getIdusu());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizar(Materia m) throws Exception {
        String sql = "UPDATE materias SET nombre=?, descripcion=?, color=? WHERE id_materia=?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, m.getNombre());
            ps.setString(2, m.getDescripcion());
            ps.setString(3, m.getColor());
            ps.setInt(4, m.getId_materia());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM materias WHERE id_materia = ?";
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
