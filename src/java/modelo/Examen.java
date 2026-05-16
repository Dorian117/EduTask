package modelo;

public class Examen {
    private int    id_examen;
    private String titulo;
    private String descripcion;
    private String fecha_hora;
    private String lugar;
    private int    id_materia;
    private int    idusu;
    private String nombreMateria;

    public int    getId_examen()               { return id_examen; }
    public void   setId_examen(int v)          { this.id_examen = v; }
    public String getTitulo()                  { return titulo; }
    public void   setTitulo(String v)          { this.titulo = v; }
    public String getDescripcion()             { return descripcion; }
    public void   setDescripcion(String v)     { this.descripcion = v; }
    public String getFecha_hora()              { return fecha_hora; }
    public void   setFecha_hora(String v)      { this.fecha_hora = v; }
    public String getLugar()                   { return lugar; }
    public void   setLugar(String v)           { this.lugar = v; }
    public int    getId_materia()              { return id_materia; }
    public void   setId_materia(int v)         { this.id_materia = v; }
    public int    getIdusu()                   { return idusu; }
    public void   setIdusu(int v)              { this.idusu = v; }
    public String getNombreMateria()           { return nombreMateria; }
    public void   setNombreMateria(String v)   { this.nombreMateria = v; }
}
