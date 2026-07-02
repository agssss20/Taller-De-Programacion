
package parciales;


public class Curso {
    private String descripcion;
    private Turno turnoO;
    private Turno turnoP;
    private double ganancia;
    
    
    public Curso(String unaDescripcion , Turno unTurnoO , Turno unTurnoP){
      this.descripcion = unaDescripcion;
      this.turnoO = unTurnoO ;
      this.turnoP = unTurnoP;
      this.ganancia = 0;
    }
    
        
    public double getGanancia() {
        return ganancia;
    }

    public String getDescripcion() {
        return descripcion;
    }
    
    
    public void agregarAlumno(Alumno alumno1){
      if((alumno1.getResidencia().equals("La Plata"))){
        turnoP.agregarAlumnoAlTurno(alumno1);
                }
      else{
        turnoO.agregarAlumnoAlTurno(alumno1);
                }
      }
    
    
    public double gananciaMensual(){
      return turnoO.gasto() + turnoP.gasto();
    }
    
    public boolean esRentable(){
      if(this.gananciaMensual()>= 800000){
        return true;
      }else{
        return false;
      }
    }
    
    
    
    @Override 
    public String toString(){
      String aux = " ";
      String aux2 = this.turnoO.toString();
      String aux3 = this.turnoP.toString();
      aux += "descripcion: " + this.getDescripcion() + " ; ganancia mensual: " + this.gananciaMensual() + " , " + " \n " + " Turno Online " + aux2+ " \n " + " Turno Presencial " + aux3 ;
      aux += " \n " + " es rentable el curso? " + this.esRentable();
      return aux;
     }
  
    
    //abstracto:en la sub clase tengo algo que se repite , se cambian los datos
    //herencia normal:cuando el metodo de ambas subclases , no tienen nada igual  
    
    
}


