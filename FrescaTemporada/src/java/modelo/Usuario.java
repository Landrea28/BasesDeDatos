package modelo;

public class Usuario {
 private int idUsuario;
 private String nombre;
 private String email;
 private String password;
    private String rol;
    
    private boolean puedeGestionarAlimentos;
    private boolean puedeGestionarUsuarios;
    private boolean puedeVerAuditoria;

    public Usuario() {
 }

 public Usuario(int idUsuario, String nombre, String email, String password, String rol) {
 this.idUsuario = idUsuario;
 this.nombre = nombre;
 this.email = email;
 this.password = password;
 this.rol = rol;
 }

 public int getIdUsuario() {
 return idUsuario;
 }

 public void setIdUsuario(int idUsuario) {
 this.idUsuario = idUsuario;
 }

 public String getNombre() {
 return nombre;
 }

 public void setNombre(String nombre) {
 this.nombre = nombre;
 }

 public String getEmail() {
 return email;
 }

 public void setEmail(String email) {
 this.email = email;
 }

 public String getPassword() {
 return password;
 }

 public void setPassword(String password) {
 this.password = password;
 }

 public String getRol() {
 return rol;
 }

    public void setRol(String rol) {
        this.rol = rol;
    }

    public boolean isPuedeGestionarAlimentos() {
        return puedeGestionarAlimentos;
    }

    public void setPuedeGestionarAlimentos(boolean puedeGestionarAlimentos) {
        this.puedeGestionarAlimentos = puedeGestionarAlimentos;
    }

    public boolean isPuedeGestionarUsuarios() {
        return puedeGestionarUsuarios;
    }

    public void setPuedeGestionarUsuarios(boolean puedeGestionarUsuarios) {
        this.puedeGestionarUsuarios = puedeGestionarUsuarios;
    }

    public boolean isPuedeVerAuditoria() {
        return puedeVerAuditoria;
    }

    public void setPuedeVerAuditoria(boolean puedeVerAuditoria) {
        this.puedeVerAuditoria = puedeVerAuditoria;
    }
}
