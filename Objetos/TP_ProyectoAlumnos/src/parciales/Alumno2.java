
package parciales;


public class Alumno2 {
    private int dni;
    private String nombre;
    private int poliza;
    private String obra;
    
    public Alumno2(int unDni , String unNom , int unaPol , String unaObra){
        this.dni = unDni;
        this.nombre = unNom;
        this.poliza = unaPol;
        this.obra = unaObra;
      }

    public int getDni() {
        return dni;
    }

    public String getNombre() {
        return nombre;
    }

    public int getPoliza() {
        return poliza;
    }

    public String getObra() {
        return obra;
    }

    public void cambiarPoliza(int pol){
       this.poliza = pol;
    }
    
    public boolean mostrarObra(String obra1){
      if(obra1 == null){
        return true;
      }
    return false;
    }
 
    
    @Override
    public String toString(){
      String aux = " ";
      aux = "dni_alumno: " + this.dni + " apellido y nombre: " + this.nombre + " poliza: " + this.poliza + " ";
      if(!this.mostrarObra(this.getObra())){
        aux += " obra: " + this.obra;
      }
      return aux;
    }
    
}
