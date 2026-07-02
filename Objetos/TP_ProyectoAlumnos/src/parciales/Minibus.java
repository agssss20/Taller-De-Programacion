
package parciales;


public class Minibus {
    private String patente;
    private int cantAlumnos;
    private int capacidad;
    private Alumno2 [] alumnos;
    
    public Minibus(String unaP , int unaC  ){
        this.patente = unaP;
        this.capacidad = unaC;
        this.cantAlumnos=0;
        this.alumnos  = new Alumno2[this.capacidad];//Java me lo inicializa en null  
      }

    public String getPatente() {
        return patente;
    }

    public int getCantAlumnos() {
        return cantAlumnos;
    }

    public int getCapacidad() {
        return capacidad;
    }
    
    public boolean estaLleno(){
      return this.capacidad == this.cantAlumnos;
    }
    
    public boolean agregarAlumno2(Alumno2 alumno1){
      if(!estaLleno()){
        this.alumnos [this.cantAlumnos] = alumno1;
        this.cantAlumnos++;
        return true;
      }
      return false;
    }
    
    
    public boolean agregarDatos(int unaPoliza , int unDni){
      for(int i=0;i<this.cantAlumnos;i++){
        if(this.alumnos[i].getDni() == unDni){
          this.alumnos[i].cambiarPoliza(unaPoliza);
        return true;
      }
        }
        return false;
    }
    
    public int cantObra(String unaO){
      int aux = 0;
      for(int i=0;i<this.getCantAlumnos();i++){
        if(this.alumnos[i].getObra().equals(unaO)){
          aux++;
        }
    }
      return aux;
          }
    
    @Override 
    public String toString(){
      String aux = " ";
      aux = "Patente: " + this.patente + " capacidad: " + this.capacidad + " \n ";
      for(int i=0;i<this.cantAlumnos;i++){
          aux += this.alumnos[i].toString() + " \n ";
        }
      return aux;
    }
    
}
