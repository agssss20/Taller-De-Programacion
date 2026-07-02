
package Finales;


public class Oficina {
    private boolean alquilada;
    private Persona persona;

    public Oficina(Persona persona) {
        this.persona = persona;
    }

    public Persona getPersona() {
        return persona;
    }

    public void setPersona(Persona persona) {
        this.persona = persona;
    }

    public boolean isAlquilada() {
        return alquilada;
    }

    
    public void setAlquilada(boolean alquilada) {
        this.alquilada = alquilada;
    }
    
    
}
