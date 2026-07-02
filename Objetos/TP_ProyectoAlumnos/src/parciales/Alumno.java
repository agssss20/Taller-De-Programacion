
package parciales;

public class Alumno {
    private int DNI;
    private String nombre;
    private String residencia;
    
    public Alumno(int unDNI , String unNombre , String unaResidencia){
        this.DNI = unDNI;
        this.nombre = unNombre;
        this.residencia = unaResidencia;
    }

    public int getDNI() {
        return DNI;
    }

    public String getNombre() {
        return nombre;
    }

    public String getResidencia() {
        return residencia;
    }
    
    @Override
    public String toString(){
      return "dni: " + DNI + " nombre: " + " Lugar: " + residencia;
    }
    
    //abstracto:la implemantacion de las subclases es completamente distinta;para los metodps es igual
    //herencia normal : el metodo de ambas sublcases tienen algo en comun;
}
