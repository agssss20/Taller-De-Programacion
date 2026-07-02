
package Finales;


public class Cama {
    private int ID;
    private boolean ocupada;
    private Paciente paciente;
    private int cant;

    public Cama(int ID, boolean ocupada, Paciente paciente) {
        this.ID = ID;
        this.ocupada = ocupada;
        this.paciente = paciente;
        this.cant = 0;
    }

    public boolean isOcupada() {
        return ocupada;
    }

    public void setOcupada(boolean ocupada) {
        this.ocupada = ocupada;
    }

    public void setPaciente(Paciente paciente) {
        this.paciente = paciente;
    }

    public Paciente getPaciente() {
        return paciente;
    }

    public void setCant(int cant) {
        this.cant = cant;
    }

    public int getCant() {
        return cant;
    }
    
    
    
}
