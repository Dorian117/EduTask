package modelo;

public class Notificacion {
    private int     id_notificacion;
    private String  mensaje;
    private boolean leida;
    private String  fecha_creacion;
    private int     idusu;

    public int     getId_notificacion()            { return id_notificacion; }
    public void    setId_notificacion(int v)       { this.id_notificacion = v; }
    public String  getMensaje()                    { return mensaje; }
    public void    setMensaje(String v)            { this.mensaje = v; }
    public boolean isLeida()                       { return leida; }
    public void    setLeida(boolean v)             { this.leida = v; }
    public String  getFecha_creacion()             { return fecha_creacion; }
    public void    setFecha_creacion(String v)     { this.fecha_creacion = v; }
    public int     getIdusu()                      { return idusu; }
    public void    setIdusu(int v)                 { this.idusu = v; }
}
