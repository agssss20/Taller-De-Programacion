
package parciales;


public class Empresa {
    private String nombre;
    private int maxProg;
    private int cantProg;
    private ProgramadorLider prograLider;
    private Programador [] programador;
    
    public Empresa(String unNom , ProgramadorLider unProL , int unMaxProg  ){
        this.nombre = unNom;
        this.prograLider = unProL;
        this.cantProg = 0;
        this.maxProg = unMaxProg;
        this.programador = new Programador[this.maxProg];//Java me inicializa en null
      }

    public String getNombre() {
        return nombre;
    }

    public int getMaxProg() {
        return maxProg;
    }

    public int getCantProg() {
        return cantProg;
    }

    public ProgramadorLider getPrograLider() {
        return prograLider;
    }
    
    public boolean estaLleno(){
      return this.cantProg == this.maxProg;
    }
    
    public void agregarProg(Programador programador1){
      if(!estaLleno()){
        this.programador[this.cantProg]=programador1;
        this.cantProg++;
 
      }
  
          }
    
    
    public double MontoTotal(){
      double monto = 0;
      monto += this.prograLider.obtenerSueldoFinal();
      for(int i=0;i<this.maxProg;i++){
        if(this.programador[i] != null){
          monto += this.programador[i].obtenerSueldoFinal();
      }}
      return monto;
    }
    
    public void aumentarSueldo(double M){
      this.prograLider.aumenatrSueldo(M);
      for(int i=0;i<this.cantProg;i++){
        if(this.programador[i] != null){
          this.programador[i].aumenatrSueldo(M);
      }}
    }
    
    @Override
    public String toString(){
      String aux = " ";
      aux += "Empresa " + "nombre: " + this.nombre + " \n " + "Programador Lider : " + "{" + this.prograLider.toString() + "}";
      for(int i=0;i<this.cantProg;i++){
        aux += "Programador " + (i+1) + " { " + this.programador[i].toString() + " } ";
      }
      return aux;
    } 
}
