package modelo;

public class Tarea {
    private int    id_tarea;
    private String titulo;
    private String descripcion;
    private String fecha_entrega;
    private String prioridad;
    private String estado;
    private int    id_materia;
    private int    idusu;
    private String nombreMateria;

    public int    getId_tarea()                { return id_tarea; }
    public void   setId_tarea(int v)           { this.id_tarea = v; }
    public String getTitulo()                  { return titulo; }
    public void   setTitulo(String v)          { this.titulo = v; }
    public String getDescripcion()             { return descripcion; }
    public void   setDescripcion(String v)     { this.descripcion = v; }
    public String getFecha_entrega()           { return fecha_entrega; }
    public void   setFecha_entrega(String v)   { this.fecha_entrega = v; }
    public String getPrioridad()               { return prioridad; }
    public void   setPrioridad(String v)       { this.prioridad = v; }
    public String getEstado()                  { return estado; }
    public void   setEstado(String v)          { this.estado = v; }
    public int    getId_materia()              { return id_materia; }
    public void   setId_materia(int v)         { this.id_materia = v; }
    public int    getIdusu()                   { return idusu; }
    public void   setIdusu(int v)              { this.idusu = v; }
    public String getNombreMateria()           { return nombreMateria; }
    public void   setNombreMateria(String v)   { this.nombreMateria = v; }
}
