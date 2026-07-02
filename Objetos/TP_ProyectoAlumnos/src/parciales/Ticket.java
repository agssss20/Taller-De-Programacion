
package parciales;


public class Ticket {
    private int numero;
    private int DNI;
    private int cantLibros ;
    private double monto;
    private String medio;
    
    public Ticket(int unNum , int unDNI , double unMonto , String unMedio, int unaCant){
        numero = unNum;
        DNI = unDNI;
        monto = unMonto;
        medio = unMedio;
        cantLibros = unaCant;
      }

    public int getNumero() {
        return numero;
    }

    public int getDNI() {
        return DNI;
    }

    public int getCantLibros() {
        return cantLibros;
    }

    public double getMonto() {
        return monto;
    }

    public String getMedio() {
        return medio;
    }
    
    public void aumentarLibros(int total){
      cantLibros += total;
    }
    
   
    
    @Override
    public String toString(){
      String aux = " ";
      aux +=  " [ " + " Nro " + numero + " DNI " + DNI + " cantLibros: " + cantLibros + " monto " + monto + " medio de pago: " + medio + " ] ";
      return aux;
      }
    
    
    
    
}
