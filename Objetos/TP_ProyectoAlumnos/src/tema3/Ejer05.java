
package tema3;


import PaqueteLectura.*;
public class Ejer05 {


    public static void main(String[] args) {
        
        Circulo circulo1;
        double radio;
        String color1 , color2;
        System.out.println("ingrese radio: ");
        radio= Lector.leerDouble();
        System.out.println("ingrese color de relleno: ");
        color1 = Lector.leerString();
        System.out.println("ingrese color de linea");
        color2 = Lector.leerString();
        
        circulo1 = new Circulo (radio , color1 , color2);
        
        System.out.println("perimetro del circulo: " + circulo1.calcularPerimetro());
        System.out.println("area del circulo: " + circulo1.calcularArea());
    }
    
}
