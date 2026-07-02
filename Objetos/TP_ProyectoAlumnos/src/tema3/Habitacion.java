
package tema3;


import PaqueteLectura.*;
public class Habitacion {
    private double costo;
    private boolean ocupada;
    private Cliente cliente;
    
    public Habitacion(){
        costo = GeneradorAleatorio.generarDouble(201)+200;
        ocupada = false;
        cliente = null;
      }

    public double getCosto() {
        return costo;
    }

    public void setCosto(double costo) {
        this.costo = costo;
    }

    public boolean isOcupada() {
        return ocupada;
    }

    private void setOcupada(boolean ocupada) {
        this.ocupada = ocupada;
    }

    public Cliente getCliente() {
        return cliente;
    }

    private void setCliente(Cliente cliente) {
        this.cliente = cliente;
    }
    
    public void ocupar(Cliente c){
      this.cliente=c;
      this.ocupada=true;
    }
    
    public void aumentarPrecio(double n){
      costo += n;
    }
    
    @Override
    public String toString(){
      String aux = "Costo: " + costo + " Estado: " + ocupada;
      if(ocupada){
        aux += cliente.toString();
      }
      return aux;
    }
}
