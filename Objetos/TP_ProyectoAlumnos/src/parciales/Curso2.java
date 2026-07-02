
package parciales;


public abstract class Curso2 {
    private String nombre;
    private double costo;
    private String fecha;
    private int cantAlumnos;
    private int maxAlumnos;
    private Alumno3 [] alumnos;
    
    public Curso2(String unNom , double unC , int unM , String unaF ){
      this.nombre = unNom;
      this.costo = unC;
      this.cantAlumnos = 0;
      this.maxAlumnos = unM;
      this.fecha = unaF;
      this.alumnos = new Alumno3 [this.maxAlumnos];//no es necesario , se inserta en orden , Java me inicializa en null
    }

    public String getNombre() {
        return nombre;
    }

    public double getCosto() {
        return costo;
    }

    public String getFecha() {
        return fecha;
    }

    public int getCantAlumnos() {
        return cantAlumnos;
    }

    public int getMaxAlumnos() {
        return maxAlumnos;
    }
    
    
    
}
