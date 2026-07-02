
package parciales;


public class Torneo {
    private String nombre;
    private int fecha;
    private double montoRecaudado;
    private double montoPagado;
    
    public Torneo(String unNom,int unaFecha,double montoR , double montoP){
        this.nombre = unNom;
        this.fecha = unaFecha;
        this.montoRecaudado = montoR;
        this.montoPagado = montoP;
      }

    public String getNombre() {
        return nombre;
    }

    public int getFecha() {
        return fecha;
    }

    public double getMontoRecaudado() {
        return montoRecaudado;
    }

    public double getMontoPagado() {
        return montoPagado;
    }
    
    
    
}
