
package Finales;


public class Persona {
    private String nombre;
    private String dni;
    private double monto;

    public Persona(String nombre, String dni) {
        this.nombre = nombre;
        this.dni = dni;
        this.monto = 0;
    }

    public void setMonto(double monto) {
        this.monto = monto;
    }

    public String getDni() {
        return dni;
    }

    public double getMonto() {
        return monto;
    }
    
    
    
    
}
