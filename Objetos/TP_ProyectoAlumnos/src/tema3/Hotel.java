
package tema3;


public class Hotel {
    private int numHabitaciones;
    private Habitacion [] habitaciones;
    
    public Hotel(int nro){
        numHabitaciones = nro;
        habitaciones = new Habitacion[nro];//Java me inicializa cada posicion del vector en null
        for(int j=0;j<nro;j++){
          habitaciones[j] = new Habitacion();//inicialiazo cada habitacion dandoles lugar en memoria
        }
      }
    

    public int getNumHabitaciones() {
        return numHabitaciones;
    }
    //no deberia existir
    private Habitacion[] getHabitaciones() {
        return habitaciones;
    }
    
    public void aumentarPrecios(double n){
        for(int i=0;i<numHabitaciones;i++){
          habitaciones[i].aumentarPrecio(n);
        }
      }
    public void agregarCliente(Cliente c,int hab){
      this.habitaciones[hab-1].ocupar(c);
    }
    
    @Override
    public String toString(){
      String aux = " ";
      for(int n=0; n <numHabitaciones;n++){
        aux += " Habitacion: " + (n+1) + ":" + this.habitaciones[n].toString() + " / ";
      }
      return aux;
    }
}
