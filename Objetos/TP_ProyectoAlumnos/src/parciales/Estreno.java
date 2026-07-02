
package parciales;


public class Estreno {
    private String titulo;
    private String tipoC;
    private double recaudacion;
    private int cantVisua;
    
    public Estreno(String unTi , String unTipo , double unaRe , int unaCantV){
        this.titulo = unTi;
        this.tipoC = unTipo;
        this.recaudacion = unaRe;
        this.cantVisua = unaCantV;
      }

    public String getTitulo() {
        return titulo;
    }

    public String getTipoC() {
        return tipoC;
    }

    public double getRecaudacion() {
        return recaudacion;
    }

    public int getCantVisua() {
        return cantVisua;
    }
    
    public double obtenerGananciaSeris(){
      double aux = 0;
      if(this.getTipoC().equals("serie")){
        aux += this.getRecaudacion();
      }
      return aux;
          }
    
    @Override
    public String toString(){
      String aux = " ";
      aux += "titulo: " + this.titulo + " tipo contenido: " + this.tipoC + " recaudacion: " + this.recaudacion + " cant visua: " + this.cantVisua + " \n ";
      return aux;
    }
    
}
