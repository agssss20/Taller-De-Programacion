
package tema4;


public class Persona {
    private String nombre;
    private int DNI;
    private int edad; 
    
    public Persona(){
     
    }
    public Persona(String unNombre, int unDNI, int unaEdad){
        this.setDNI(unDNI);
        this.setNombre(unNombre);
        this.setEdad(unaEdad);
    }
    
    public String toString(){
      String aux = " Mi nombre es: " + this.getNombre() + " , mi dni es: " + this.getDNI() + " , tengo " + this.getEdad() + " años ";
      return aux;
    }
    

    public int getDNI() {
        return DNI;
    }

    public int getEdad() {
        return edad;
    }

    public String getNombre() {
        return nombre;
    }

    public void setDNI(int unDNI) {
        DNI = unDNI;
    }

    public void setEdad(int unaEdad) {
        edad = unaEdad;
    }

    public void setNombre(String unNombre) {
        nombre = unNombre;
    }
    
    
    
}
