package modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class PerfilDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public List<Perfil> listarTodos() {
        List<Perfil> lista = new ArrayList<>();
        String sql = "SELECT * FROM KLS_PERFILES ORDER BY nombre ASC";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Perfil p = new Perfil();
                p.setNombre(rs.getString("nombre"));
                p.setPermAlimentos(rs.getInt("perm_alimentos") == 1);
                p.setPermUsuarios(rs.getInt("perm_usuarios") == 1);
                p.setPermAuditoria(rs.getInt("perm_auditoria") == 1);
                lista.add(p);
            }
        } catch (Exception e) {
            System.err.println("Error en PerfilDAO.listarTodos: " + e.getMessage());
            e.printStackTrace();
        } finally {
            cerrarConexiones();
        }
        return lista;
    }

    public boolean registrar(Perfil p) {
        String sql = "INSERT INTO KLS_PERFILES (nombre, perm_alimentos, perm_usuarios, perm_auditoria) VALUES (?, ?, ?, ?)";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, p.getNombre().toLowerCase());
            ps.setInt(2, p.isPermAlimentos() ? 1 : 0);
            ps.setInt(3, p.isPermUsuarios() ? 1 : 0);
            ps.setInt(4, p.isPermAuditoria() ? 1 : 0);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error en PerfilDAO.registrar: " + e.getMessage());
            e.printStackTrace();
        } finally {
            cerrarConexiones();
        }
        return false;
    }

    public boolean actualizar(Perfil p) {
        String sql = "UPDATE KLS_PERFILES SET perm_alimentos=?, perm_usuarios=?, perm_auditoria=? WHERE nombre=?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, p.isPermAlimentos() ? 1 : 0);
            ps.setInt(2, p.isPermUsuarios() ? 1 : 0);
            ps.setInt(3, p.isPermAuditoria() ? 1 : 0);
            ps.setString(4, p.getNombre());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error en PerfilDAO.actualizar: " + e.getMessage());
            e.printStackTrace();
        } finally {
            cerrarConexiones();
        }
        return false;
    }

    public boolean eliminar(String nombre) {
        String sql = "DELETE FROM KLS_PERFILES WHERE nombre=?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, nombre);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error en PerfilDAO.eliminar: " + e.getMessage());
            e.printStackTrace();
        } finally {
            cerrarConexiones();
        }
        return false;
    }

    private void cerrarConexiones() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
