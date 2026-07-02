
package parciales;


public class Programador {
    private String nombre;
    private double sueldo;
    private int cantLineas;
    private String lenguaje;

    
    public Programador(String unNom , double unSuel , int cantL , String len ){
        this.nombre = unNom;
        this.sueldo = unSuel;
        this.cantLineas = cantL;
        this.lenguaje = len;
      }

    public String getNombre() {
        return nombre;
    }

    public double getSueldo() {
        return sueldo;
    }

    public int getCantLineas() {
        return cantLineas;
    }

    public String getLenguaje() {
        return lenguaje;
    }

    public void aumenatrSueldo(double sueldo) {//lo uso para aumentar el sueldo
        this.sueldo += sueldo;
    }
   
    
    public double obtenerSueldoFinal(){
      double aux = this.getSueldo();
      if(this.getCantLineas() > 200){
        aux += 50000;
      }
      return aux;
          }
    
    @Override
    public String toString(){
      String aux = " ";
      aux += " nombre " + this.nombre + " lenguaje preferido: " + this.lenguaje + " sueldo final: " + this.obtenerSueldoFinal() + " \n ";
      return aux;}
}
