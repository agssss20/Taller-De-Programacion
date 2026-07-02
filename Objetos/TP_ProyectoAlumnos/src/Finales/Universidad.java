
package Finales;


public class Universidad {
    private int maxAlu;
    private int cantAlu;
    private Alumno[] alumnos;

    public Universidad(int max) {
        this.maxAlu = max;
        this.cantAlu = 0;
        this.alumnos= new Alumno[maxAlu];
        inicializarVector(maxAlu);
    }
    
    public void inicializarVector(int maxAlu){
        for(int i =0  ; i <maxAlu ; i++){
            this.alumnos[i]=null;
        }
    }
    
    public boolean estaLleno(){//me devuelve verdadero si esta lleno el vector
        return this.maxAlu == this.cantAlu;
    }
    
    public void agregarAlumno(Alumno alu){
        if(!estaLleno()){
            this.alumnos[cantAlu]=alu;
            this.cantAlu++;
        }
    }
    
    public void agregarExamenLegajo(String legajo,Examen exa){
        boolean check = false;
        int j =0;
        while(j <= this.cantAlu && !check){
            if(alumnos[j].getNumLegajo().equals(legajo)){
                this.alumnos[j].agregarExamen(exa);
                check=true;
        }
            j++;
        }
    }
    
    public int cantExa(String mes , int anio , String moda){
        int aux = 0;
        for(int i =0; i<cantAlu;i++){
            aux += this.alumnos[i].cantExamenes(mes,anio,moda);
        }
        return aux;
    }
    
    public Alumno mejorPromedio(){
        Alumno max =null;
        double act = 0;
        double maxCant = -1;
        for(int i=0; i < this.cantAlu;i++){
            act = this.alumnos[i].obtenerPromedio();
            if(act > maxCant){
                maxCant=act;
                max=this.alumnos[i];
            }
        }
        return max;
    }

    
    
    
    
    

}
