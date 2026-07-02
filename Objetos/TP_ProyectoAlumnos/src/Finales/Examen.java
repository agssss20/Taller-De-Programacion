
package Finales;


public class Examen {
    private String mes;
    private int anio;
    private double calificacion;
    private String modalidad;

    public Examen(String mes, int anio, int calificacion, String modalidad) {
        this.mes = mes;
        this.anio = anio;
        this.calificacion = calificacion;
        this.modalidad = modalidad;
    }

    public String getMes() {
        return mes;
    }

    public int getAnio() {
        return anio;
    }

    public String getModalidad() {
        return modalidad;
    }

    public double getCalificacion() {
        return calificacion;
    }
    
    
    
}
