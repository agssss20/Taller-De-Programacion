
package parciales;


public class Viaje {
    private String nombreColegio;
    private String fecha;
    private String destino;
    private Minibus minibus1;
    private Minibus minibus2;
    
    public Viaje(String unNom, String unaFecha , String unDes , Minibus unMin1 , Minibus unMin2){
        this.nombreColegio = unNom;
        this.fecha = unaFecha;
        this.destino = unDes;
        this.minibus1 = unMin1;
        this.minibus2 = unMin2;
      }

    public String getNombreColegio() {
        return nombreColegio;
    }

    public String getFecha() {
        return fecha;
    }

    public String getDestino() {
        return destino;
    }

    public Minibus getMinibus1() {
        return minibus1;
    }

    public Minibus getMinibus2() {
        return minibus2;
    }
    
    public String llenarBus(Alumno2 alumno1){
      if(this.minibus1.getCantAlumnos()<this.minibus2.getCantAlumnos()){
        this.minibus1.agregarAlumno2(alumno1);
        return this.minibus1.getPatente();
      }else{
        this.minibus2.agregarAlumno2(alumno1);
        return this.minibus2.getPatente();
      }
   }
    
    public int cantTotalObras(String unaO){
      int aux = 0;
      aux = this.minibus1.cantObra(unaO) + this.minibus2.cantObra(unaO);
      return aux;
    }
    
    public int cantTotalAlum(){
      int aux = 0;
      aux += this.minibus1.getCantAlumnos() + this.minibus2.getCantAlumnos();
      return aux;
    }
    
    public void recorrerYCambiar(int pol , int dni){
      this.minibus1.agregarDatos(pol, dni);
      this.minibus2.agregarDatos(pol, dni);
      }
    
    
    
    @Override
    public String toString(){
      String aux = " ";
      aux = "Viaje escolar: " + " Fecha: " + this.fecha + "," + " cant total alum: " + this.cantTotalAlum() + " \n ";
      aux += "Minibus1: " + this.minibus1.toString() + " \n " + "Minibus2: " +this.minibus2.toString();
      return aux;
    }
    
    
    
    
}
