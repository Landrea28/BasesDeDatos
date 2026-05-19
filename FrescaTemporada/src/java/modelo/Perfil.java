package modelo;

public class Perfil {
    private String nombre;
    private boolean permAlimentos;
    private boolean permUsuarios;
    private boolean permAuditoria;

    public Perfil() {}

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public boolean isPermAlimentos() { return permAlimentos; }
    public void setPermAlimentos(boolean permAlimentos) { this.permAlimentos = permAlimentos; }

    public boolean isPermUsuarios() { return permUsuarios; }
    public void setPermUsuarios(boolean permUsuarios) { this.permUsuarios = permUsuarios; }

    public boolean isPermAuditoria() { return permAuditoria; }
    public void setPermAuditoria(boolean permAuditoria) { this.permAuditoria = permAuditoria; }
}
