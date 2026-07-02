package Finales;

public class Alumno {
    private String nombre;
    private String apellido;
    private String numLegajo;
    private int maxExa;
    private int cantExa;
    private Examen[] examenes;

    public Alumno(String nombre, String apellido, String numLegajo,int maxE ) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.numLegajo = numLegajo;
        this.maxExa = maxE;
        this.cantExa=0;
        this.examenes = new Examen[maxExa];
        inicializarVector(this.maxExa);
    }
    
    public void inicializarVector(int maxE){
        for(int i=0;i<maxE;i++){
            this.examenes[i]=null;
        }
    }

    public String getNumLegajo() {
        return numLegajo;
    }
    
    
    public boolean estaLleno(){
        return this.maxExa == this.cantExa;
    }
    
    public void agregarExamen(Examen exa){
        if(!estaLleno()){
            this.examenes[cantExa]= exa;
            this.cantExa++;
        }
    }
    
    public int cantExamenes(String mes , int anio , String moda){
        int aux=0;
        for(int i =0; i <this.cantExa;i++){
            if(this.examenes[i].getAnio()==anio && this.examenes[i].getMes().equals(mes) && this.examenes[i].getModalidad().equals(moda)){
                aux++;
            }
        }
        return aux;
    }
    
    public double obtenerPromedio(){
        double aux=0;
        for(int i =0;i<this.cantExa;i++){
            aux += this.examenes[i].getCalificacion();
        }
        return aux/this.cantExa;
    }

    @Override
    public String toString() {
        return "Alumno{" + "nombre=" + nombre + ", apellido=" + apellido + '}';
    }
    
    
    
}
