
package parciales;


public class Caja {
    private int cantTickets;
    private boolean disponible;
    private int capMaxTicket ;
    private Ticket [] unTicket;
    
    
    public Caja(int n){
        this.capMaxTicket = n;
        cantTickets = 0;
        disponible = true;
        unTicket = new Ticket[capMaxTicket];
        
      }

    public int getCapMaxTicket() {
        return capMaxTicket;
    }


    public boolean isDisponible() {
        return disponible;
    }


    public int getCantTickets() {
        return cantTickets;
    }

    public boolean estaLleno(){
      return capMaxTicket == cantTickets;}
    
    public boolean agregarTicket(Ticket ticket1){
      if(!estaLleno()){
        this.unTicket [cantTickets]=ticket1;
        this.cantTickets++;
        return true;
      }
        return false;
    }
    
    public int totalLibros(){
      int total2=0;
      for(int i=0;i<cantTickets;i++){
        total2 += unTicket[i].getCantLibros();
      }
      return total2;
    }

    public void setDisponible(boolean disponible) {
        this.disponible = disponible;
    }
  
    
    public Ticket recorrerTicket(double montoA){
      Ticket ticketAux = null ;
       for(int i=0;i<cantTickets;i++){
        if(montoA < unTicket[i].getMonto()){
           montoA = unTicket[i].getMonto();
           ticketAux = unTicket[i];
        }
      }
      return ticketAux;
    }
    
    @Override
    public String toString(){
      String aux = " ";
      for(int i=0;i<cantTickets;i++){
        aux += " \n " + "disponibilidad: " + disponible + " tickets emitidos: " + cantTickets + " ticket: " + this.unTicket[i].toString() ;
    }
    return aux;
    }
    
    
    
}
