
package parciales;


public class Plataforma {
    private String nombre;
    private int cantSus;
    private int maxEstre;
    private int meses;
    private Estreno [][] estrenos;
    private int [] cantCate;
    
    public Plataforma(String unNom , int cantS , int maxE ){
        this.nombre = unNom;
        this.cantSus = cantS;
        this.maxEstre = maxE;
        this.meses = 12;
        this.estrenos = new  Estreno [this.maxEstre][12];
        inicializarMatriz(this.maxEstre,12);
        this.cantCate = new int [maxEstre];
        inicializarVector();
      }
    
    private void inicializarMatriz(int e , int m){
      for(int i=0;i<e;i++){
        for(int j=0;j<m;j++){
          this.estrenos[i][j] = null;
        }
      }
    }
    
    private void inicializarVector(){
      for(int i=0;i<maxEstre;i++){
        this.cantCate[i]=0;
      }
          }
            
            
    public String getNombre() {
        return nombre;
    }

    public int getCantSus() {
        return cantSus;
    }

    public int getMaxEstre() {
        return maxEstre;
    }


    public int getMeses() {
        return meses;
    }
    
    
    public void agregarEstreno(Estreno estreno1,int cate){
      if(this.cantCate[cate-1] < 12){
        this.estrenos[cate-1][this.cantCate[cate-1]] = estreno1 ;
        this.cantCate[cate-1] += 1 ;
         }
        }
    
    public double obtenerTotalSeries(){
      double aux = 0;
      for(int i=0;i<this.maxEstre;i++){
        for(int j=0;j<this.cantCate[i];j++){
          aux += this.estrenos[i][j].obtenerGananciaSeris();
        }
            }
      return aux;
          }
    
    public String metodoXCategoria(int cate){
      String aux = "Categoria " + cate + " \n ";
      for(int i=0;i<this.cantCate[cate-1];i++){
          aux += "mes: " + (i+1) + " \n ";
          aux += this.estrenos[cate-1][i].toString();
            }
      return aux;
          }
    
 
    @Override
    public String toString(){
      String aux = " ";
      aux += "Plataforma: " + this.nombre + " cant sus: " + this.cantSus + " \n ";
      for(int i=1;i<this.maxEstre;i++){
        aux += this.metodoXCategoria(i);
        }
      return aux ;
    }
    
    
   
}
