
package parciales;


public class Libreria {
    private String nombre;
    private int numVenta;
    private Caja[] unaCaja ;
    
    public Libreria(String unNombre , int n){
        nombre = unNombre;
        this.numVenta = 0;
        unaCaja = new Caja[4];//Java me inicializa las posiciones en null pero lo inicializo igual
        for (int i=0;i< 4;i++){
           unaCaja[i] = new Caja(n);}
      }

  

    public String getNombre() {
        return nombre;
    }

    public int getNumVenta() {
        return numVenta;
    }
    public void agregarNum(){
      this.numVenta++;
    }
    
    public void agregar(int numCaj , int unDNI , double unMonto , String unMedio, int unaCant){
      Ticket ticket1= new Ticket(this.getNumVenta(),unDNI,unMonto,unMedio,unaCant);
      this.agregarNum();
      unaCaja[numCaj-1].agregarTicket(ticket1);
    }
    
    
    public void disponibilidad(int n){
      for(int i=0;i<4;i++){
        if(n > unaCaja[i].totalLibros()){
          unaCaja[i].setDisponible(false);
        }
      }
    }
    
    
    public Ticket recorrerCaja(){
       double montoA = -1;
       Ticket ticketAux;
       ticketAux = null;
       Ticket ticketAux2 = null;
       for(int i=0;i<4;i++){
         ticketAux = unaCaja[i].recorrerTicket(montoA);//lo hago para no recorer varios veces y llamar al metodo varias veces
         if((ticketAux != null)){
           montoA = ticketAux.getMonto();
           ticketAux2 = ticketAux;
         }
       }
       if(ticketAux2 == null){
           System.out.println("no hay ticket,ticket nulo");
       }
       return ticketAux2;
    }
    

    @Override 
    public String toString(){
      String aux= " ";
        System.out.println("");
      for(int i=0;i<4;i++){
        aux += "Caja: "+ (i+1) + " \n " +  this.unaCaja[i].toString() + " / " + " \n " ;
      }
      return aux;
    }
    
    
    
}

