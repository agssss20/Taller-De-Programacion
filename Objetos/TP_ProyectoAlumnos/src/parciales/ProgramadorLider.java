
package parciales;


public class ProgramadorLider extends Programador{//al manejar los mismos datos uso un extends
    private int antiguedad;
    private int cantProyectos;
    
    public ProgramadorLider(String unNom , double unSuel , int cantL , String len , int ant , int cantP){
        super(unNom,unSuel,cantL,len);
        this.antiguedad = ant;
        this.cantProyectos = cantP;
      }

    public int getAntiguedad() {
        return antiguedad;
    }

    public int getCantProyectos() {
        return cantProyectos;
    }
    
    @Override
    public double obtenerSueldoFinal(){
      return super.obtenerSueldoFinal() + ((10000 * this.getAntiguedad()) + (20000*this.getCantProyectos()));
    }    
    
    
}
