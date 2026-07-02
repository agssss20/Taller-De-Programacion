
package parciales;


public class Turno {
    private String nombre;
    private double sueldoDocente;
    private double costoCuota;
    private int cantAlumnos;
    private int maxAlumnos;
    private Alumno [] alumno;
    
    public Turno(String unNombre , double unSueldo , double unaCuota , int maxAlum){
        this.nombre = unNombre;
        this.sueldoDocente = unSueldo;
        this.costoCuota = unaCuota;
        this.cantAlumnos = 0;
        this.maxAlumnos = maxAlum;
        this.alumno = new Alumno [maxAlum]; //me inicializa las posesiones en null
      }


    public int getCantAlumnos() {
        return cantAlumnos;
    }

    public String getNombre() {
        return nombre;
    }

    public double getSueldoDocente() {
        return sueldoDocente;
    }

    public double getCostoCuota() {
        return costoCuota;
    }

    public int getMaxAlumnos() {
        return maxAlumnos;
    }
    

    
     public boolean estaLleno(){
      return this.getCantAlumnos() == this.getMaxAlumnos();
    }
     
    public void aumentarAlumnos(){
      this.cantAlumnos++;
    }
    
            
    public void agregarAlumnoAlTurno(Alumno alumno1){
      if(!estaLleno()){
        int aux = this.getCantAlumnos();
        this.alumno[aux] = alumno1;
        this.aumentarAlumnos();
      }
    }
    
    public String devolverInfo(){
      String aux = " ";
      String aux2 =" ";
      for(int i=0;i<this.getCantAlumnos();i++){
          aux2 += "Alumno "+ (i+1) +  "{"  +  this.alumno[i].toString() + "}" ;
      }
      aux +=  aux2  ;
      return aux;
    }
    
    public double gasto(){
      return (this.getCantAlumnos()*this.getCostoCuota()) - this.getSueldoDocente();
      
    }
    
    @Override
    public String toString(){
       String aux=" ";
       aux += "{" + " nombre del docente: " +  nombre + " ; " + this.devolverInfo() + "}";
       return aux;
    }
    
    
    
}
