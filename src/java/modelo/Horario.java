package modelo;

public class Horario {
    private int    id_horario;
    private String dia_semana;
    private String hora_inicio;
    private String hora_fin;
    private String aula;
    private int    id_materia;
    private int    idusu;
    private String nombreMateria;

    public int    getId_horario()              { return id_horario; }
    public void   setId_horario(int v)         { this.id_horario = v; }
    public String getDia_semana()              { return dia_semana; }
    public void   setDia_semana(String v)      { this.dia_semana = v; }
    public String getHora_inicio()             { return hora_inicio; }
    public void   setHora_inicio(String v)     { this.hora_inicio = v; }
    public String getHora_fin()                { return hora_fin; }
    public void   setHora_fin(String v)        { this.hora_fin = v; }
    public String getAula()                    { return aula; }
    public void   setAula(String v)            { this.aula = v; }
    public int    getId_materia()              { return id_materia; }
    public void   setId_materia(int v)         { this.id_materia = v; }
    public int    getIdusu()                   { return idusu; }
    public void   setIdusu(int v)              { this.idusu = v; }
    public String getNombreMateria()           { return nombreMateria; }
    public void   setNombreMateria(String v)   { this.nombreMateria = v; }
}
