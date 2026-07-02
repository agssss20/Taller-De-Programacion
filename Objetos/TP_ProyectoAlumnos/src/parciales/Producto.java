
package parciales;


public class Producto {
    private int codigo;
    private String nombre;
    private String marca;
    private int cantUni;
    private double precioU;
    
    public Producto(int unCod , String unNom , String unaM , int unaCant , double unP){
        this.codigo = unCod;
        this.nombre = unNom;
        this.marca = unaM;
        this.cantUni = unaCant; 
        this.precioU = unP;
               
      }

    public int getCodigo() {
        return codigo;
    }

    public String getNombre() {
        return nombre;
    }

    public String getMarca() {
        return marca;
    }

    public int getCantUni() {
        return cantUni;
    }

    public double getPrecioU() {
        return precioU;
    }
    
    public boolean sinUnidades(){
      if(this.getCantUni()==0){
        return true;
      }else{
        return false;}
          }
    
    @Override
    public String toString(){
      String aux = " ";
      aux += "codigo: " + this.codigo + " nombre: " + this.nombre + " marca: " + this.marca + " cant uni: " + this.cantUni + " precio: " + this.precioU;
      return aux;}
    
    
}
