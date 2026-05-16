package modelo;

public class Materia {
    private int    id_materia;
    private String nombre;
    private String descripcion;
    private String color;
    private int    idusu;

    public int    getId_materia()              { return id_materia; }
    public void   setId_materia(int v)         { this.id_materia = v; }
    public String getNombre()                  { return nombre; }
    public void   setNombre(String v)          { this.nombre = v; }
    public String getDescripcion()             { return descripcion; }
    public void   setDescripcion(String v)     { this.descripcion = v; }
    public String getColor()                   { return color; }
    public void   setColor(String v)           { this.color = v; }
    public int    getIdusu()                   { return idusu; }
    public void   setIdusu(int v)              { this.idusu = v; }
}
