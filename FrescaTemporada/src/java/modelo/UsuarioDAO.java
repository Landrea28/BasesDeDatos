package modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UsuarioDAO {
 Conexion cn = new Conexion();
 Connection con;
 PreparedStatement ps;
 ResultSet rs;

    public Usuario validar(String email, String password) {
        Usuario user = null;
        String sql = "SELECT u.*, p.perm_alimentos, p.perm_usuarios, p.perm_auditoria FROM KLS_USUARIOS u LEFT JOIN KLS_PERFILES p ON LOWER(u.rol) = LOWER(p.nombre) WHERE u.email = ? AND u.password = ?";
        try {
 con = cn.getConnection();
 if (con != null) {
 ps = con.prepareStatement(sql);
 ps.setString(1, email);
 ps.setString(2, password);
 rs = ps.executeQuery();
 if (rs.next()) {
 user = new Usuario();
 user.setIdUsuario(rs.getInt("id_usuario"));
 user.setNombre(rs.getString("nombre"));
 user.setEmail(rs.getString("email"));
 user.setPassword(rs.getString("password"));
                    user.setRol(rs.getString("rol"));
                    // Permisos from JOIN (using default false if null)
                    user.setPuedeGestionarAlimentos(rs.getInt("perm_alimentos") == 1);
                    user.setPuedeGestionarUsuarios(rs.getInt("perm_usuarios") == 1);
                    user.setPuedeVerAuditoria(rs.getInt("perm_auditoria") == 1);
                }
            }
 } catch (Exception e) {
 System.err.println("Error en UsuarioDAO.validar: " + e.getMessage());
 e.printStackTrace();
 } finally {
 try {
 if (rs != null) rs.close();
 if (ps != null) ps.close();
 if (con != null) con.close();
 } catch (Exception e) {
 e.printStackTrace();
 }
 }
 return user;
 }

 public boolean registrar(Usuario user) {
 String sql = "INSERT INTO KLS_USUARIOS (nombre, email, password, rol) VALUES (?, ?, ?, ?)";
 try {
 con = cn.getConnection();
 if (con != null) {
 ps = con.prepareStatement(sql);
 ps.setString(1, user.getNombre());
 ps.setString(2, user.getEmail());
 ps.setString(3, user.getPassword());
 ps.setString(4, user.getRol() != null ? user.getRol() : "usuario");
 int filasAfectadas = ps.executeUpdate();
 return filasAfectadas > 0;
 } else {
 System.err.println("Error en UsuarioDAO.registrar: La conexión es nula.");
 return false;
 }
 } catch (Exception e) {
 System.err.println("Error en UsuarioDAO.registrar: " + e.getMessage());
 e.printStackTrace();
 } finally {
 try {
 if (ps != null) ps.close();
 if (con != null) con.close();
 } catch (Exception e) {
 e.printStackTrace();
 }
 }
 return false;
 }

    public java.util.List<Usuario> listarTodos() {
        java.util.List<Usuario> lista = new java.util.ArrayList<>();
        String sql = "SELECT u.*, p.perm_alimentos, p.perm_usuarios, p.perm_auditoria FROM KLS_USUARIOS u LEFT JOIN KLS_PERFILES p ON LOWER(u.rol) = LOWER(p.nombre) ORDER BY u.id_usuario DESC";
        try {
 con = cn.getConnection();
 ps = con.prepareStatement(sql);
 rs = ps.executeQuery();
 while (rs.next()) {
 Usuario user = new Usuario();
 user.setIdUsuario(rs.getInt("id_usuario"));
 user.setNombre(rs.getString("nombre"));
 user.setEmail(rs.getString("email"));
 user.setPassword(rs.getString("password"));
                user.setRol(rs.getString("rol"));
                user.setPuedeGestionarAlimentos(rs.getInt("perm_alimentos") == 1);
                user.setPuedeGestionarUsuarios(rs.getInt("perm_usuarios") == 1);
                user.setPuedeVerAuditoria(rs.getInt("perm_auditoria") == 1);
                lista.add(user);
 }
 } catch (Exception e) {
 System.err.println("Error en UsuarioDAO.listarTodos: " + e.getMessage());
 e.printStackTrace();
 } finally {
 try {
 if (rs != null) rs.close();
 if (ps != null) ps.close();
 if (con != null) con.close();
 } catch (Exception e) {
 e.printStackTrace();
 }
 }
 return lista;
 }

 public boolean actualizar(Usuario user) {
 String sql = "UPDATE KLS_USUARIOS SET nombre=?, email=?, rol=? WHERE id_usuario=?";
 try {
 con = cn.getConnection();
 ps = con.prepareStatement(sql);
 ps.setString(1, user.getNombre());
 ps.setString(2, user.getEmail());
 ps.setString(3, user.getRol());
 ps.setInt(4, user.getIdUsuario());
 int r = ps.executeUpdate();
 return r > 0;
 } catch (Exception e) {
 System.err.println("Error en UsuarioDAO.actualizar: " + e.getMessage());
 e.printStackTrace();
 } finally {
 try {
 if (ps != null) ps.close();
 if (con != null) con.close();
 } catch (Exception e) {
 e.printStackTrace();
 }
 }
 return false;
 }

 public boolean eliminar(int idUsuario) {
 String sql = "DELETE FROM KLS_USUARIOS WHERE id_usuario=?";
 try {
 con = cn.getConnection();
 ps = con.prepareStatement(sql);
 ps.setInt(1, idUsuario);
 int r = ps.executeUpdate();
 return r > 0;
 } catch (Exception e) {
 System.err.println("Error en UsuarioDAO.eliminar: " + e.getMessage());
 e.printStackTrace();
 } finally {
 try {
 if (ps != null) ps.close();
 if (con != null) con.close();
 } catch (Exception e) {
 e.printStackTrace();
 }
 }
 return false;
 }
}
