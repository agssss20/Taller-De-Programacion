
package parciales;


public class SitioProfesional extends Sitio {
    private Torneo[] torneos;
    private int maxTorneos;
    private int cantTorneos;
    
    public SitioProfesional(String unNom , String unaDire ,int unaMax){
      super(unNom,unaDire);
      this.maxTorneos = unaMax;
      this.cantTorneos=0;
      this.torneos = new Torneo [this.maxTorneos];//Java me lo inicializa en null
    }

    public int getMaxTorneos() {
        return maxTorneos;
    }

    public int getCantTorneos() {
        return cantTorneos;
    }
    
    
    public boolean estaLleno(){
      return this.getCantTorneos() == this.getMaxTorneos();
    }
    
    public boolean registrarSitioProfesional(Torneo torneo1){
      boolean aux ;
      if(!estaLleno()){
        this.torneos [cantTorneos] = torneo1;
        this.cantTorneos++;
        aux = true;
       }else{
        aux = false;
      }
    super.setCantUsuarios(super.getCantUsuarios()+1);
    return aux;
    }
    
    public double cotizarSitio(){
      double aux = 0;
      aux += (this.getCantTorneos()*1000);
      for(int i=0;i<this.getCantTorneos();i++){
        aux += this.torneos[i].getMontoRecaudado() - this.torneos[i].getMontoPagado();
      }
      return aux;
     }
    
    
    
    
    
    
    
}
