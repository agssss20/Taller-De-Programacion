
package parciales;


public class Sandwich {
    private String nombre;
    private Pan pan;
    private int maxIngredientes;
    private int cantIngredientes;
    private Ingrediente [] ingredientes;
    
    public Sandwich(String unNom , Pan unP , int maxI ){
        this.nombre = unNom;
        this.pan = unP;
        this.maxIngredientes=maxI;
        this.cantIngredientes =0;
        this.ingredientes = new Ingrediente[this.maxIngredientes];//Java me inicializa en null
      }

    public String getNombre() {
        return nombre;
    }

    public Pan getPan() {
        return pan;
    }

    public int getMaxIngredientes() {
        return maxIngredientes;
    }

    public int getCantIngredientes() {
        return cantIngredientes;
    }
    
    public boolean estaLleno(){
      return maxIngredientes == cantIngredientes;
    }
    
    public void agregarIngrediente(Ingrediente ingrediente1){
        if(!estaLleno()){
          this.ingredientes[cantIngredientes]=ingrediente1;
          this.cantIngredientes++;
          
        }
      }
    
    public double obtenerPrecioPan(){
      double aux ;
      aux = this.pan.costo();
      return aux;
      }
    
    public double obtenerPrecioIngre(){
      double aux=0;
      for(int i=0;i<this.cantIngredientes;i++){
        aux += this.ingredientes[i].costo();
      }
      return aux;
          }
    
    public double CostoFinal(){
      double aux ;
      aux = this.obtenerPrecioIngre() + this.obtenerPrecioPan() ;
      return aux;
    }
    
    
    
    
    @Override
    public String toString(){
      String aux = " " ;
      aux += "nombre: " + this.nombre + " \n " + "un pan: " +  this.pan.toString() + " \n ";
      for(int i=0;i<this.cantIngredientes;i++){
        aux +=  "un ingrediente: " + this.ingredientes[i].toString() + " \n ";
      }
      aux += " costo Final: " + this.CostoFinal();
      return aux;
    }
    
}
