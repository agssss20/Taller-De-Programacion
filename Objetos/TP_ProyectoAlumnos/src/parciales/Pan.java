
package parciales;


public class Pan extends Componente{
    private String calidad;
    
    public Pan(String unNom , double unC , String unaCali){
        super(unNom,unC);
        this.calidad = unaCali;
      }

    public String getCalidad() {
        return calidad;
    }
    
    @Override
    public double costo(){
      double aux = super.costo();
      if(this.calidad.equals("Premium")){
          aux += this.getCosto()*20/100;
        }
      return aux;
    }
    
    @Override
    public String toString(){
      return super.toString() + "-" + " calidad: " + this.getCalidad();
    }
    
    
}
