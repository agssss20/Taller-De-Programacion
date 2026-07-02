
package tema4;


public class Circulo extends Figura {
    private double radio;
    
    public Circulo(double unRadio , String unColorRelleno , String unColorLinea){
      super(unColorRelleno,unColorLinea);
      this.setRadio(unRadio);
    }

    public double getRadio() {
        return radio;
    }

    public void setRadio(double radio) {
        this.radio = radio;
    }
    
@Override
    public double calcularPerimetro(){
        double aux = Math.PI*(this.radio*this.radio);
        return aux;
    }
@Override
    public double calcularArea(){
      double aux = Math.PI*(this.radio*this.radio);
      return aux;
    }
    
    public String toString(){
      return super.toString()+
         " Radio: " + this.radio;
    }
}

