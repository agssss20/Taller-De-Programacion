
package parciales;


public class Supermercado {
    private String nombre;
    private String direccion;
    private int maxGondola ;
    private int maxEstantes;
    private Producto [][] estructura; 
    
    public Supermercado(String unNom , String unaDire , int maxG , int maxE ){
        this.nombre = unNom;
        this.direccion = unaDire;
        this.maxEstantes = maxE;
        this.maxGondola = maxG;
        this.estructura = new Producto [this.maxGondola][this.maxEstantes];
        this.inicializarMatriz(this.maxGondola,this.maxEstantes);
      }
    
    public void inicializarMatriz(int m , int e){
      for(int i=0;i<m;i++){
        for(int j=0;j<e;j++){
            this.estructura[i][j] = null;
        }
          }
          }

    public String getNombre() {
        return nombre;
    }

    public String getDireccion() {
        return direccion;
    }


    public int getMaxGondola() {
        return maxGondola;
    }

    public int getMaxEstantes() {
        return maxEstantes;
    }
    
    
   
    
    
    public void agregarProducto(Producto producto1,int x,int y){
      if(this.estructura[x-1][y-1] == null){
        this.estructura [x-1][y-1] = producto1;
        
       }
       
          }
    
    public String mostrarEstantesConProductos(int x){
      String aux = " ";
        for(int j=0;j<this.getMaxEstantes();j++)
          if(this.estructura[x-1][j].sinUnidades()){
            aux += this.estructura[x-1][j].toString();
            this.estructura[x-1][j] = null;
          }
      return aux;
    }
    
    public int gondolaMasgrande(String marca){
      int max =-1;
      int maxGon = -1;
      int cant =0;
      for(int i=0;i<this.getMaxGondola();i++){
        for(int j=0;j<this.getMaxEstantes();j++){
          if(this.estructura[i][j].getMarca().equals(marca) ){
            cant++;}
        }
        if(max < cant){
          max = cant;
          maxGon = i; }
      }
      return maxGon;}
    
    @Override
    public String toString(){
      String aux = " ";
      aux += "Supermercado: " + this.nombre + " direccion: " + this.direccion + " \n ";
      for(int i=0;i<this.getMaxGondola();i++){
        aux += " Gondola: " + (i+1) + " \n ";
        for(int j=0;j<this.getMaxEstantes();j++){
          if(this.estructura[i][j] != null){
            aux += "Estante: " + (j+1) +"{" + this.estructura[i][j].toString()+ "}" + " \n ";
          }}
      }
      return aux;
      }
}
