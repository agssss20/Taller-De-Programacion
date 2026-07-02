
package parciales;


public class Ingrediente extends Componente{
    private String grupo;
    
    public Ingrediente(String unNom , double unCo , String unG){
       super(unNom,unCo);
       this.grupo = unG;
    }

    public String getGrupo() {
        return grupo;
    }
    @Override
    public double costo(){
      double aux = super.costo();
      if(this.grupo.equals("B")){
        aux += this.getCosto()*10/100;
      }
      return aux;
    }
    
    @Override
    public String toString(){
      return super.toString() + "-" + " Grupo: " + this.getGrupo();
      
    }
    
}
