
package parciales;


public abstract class Componente {
    private String nombre;
    private double costo;
    
    public Componente(String unNom , double unC){
        this.nombre = unNom;
        this.costo = unC;
    }

    public String getNombre() {
        return nombre;
    }

    public double getCosto() {
        return costo;
    }
    
    public double costo(){
      return this.getCosto();
    }
    
    @Override 
    public String toString(){
      String aux = " ";
      aux += "Nombre: " + this.getNombre() + "-" +  " costo: " + this.getCosto() ;
      return aux;
    }
    
    
}
