
package tema3;


import PaqueteLectura.*;
public class Ejer01 {


    public static void main(String[] args) {
        
        System.out.println("ingrese los 3 valores de los lados del triangulo , su color de relleno y su color de linea: ");
        Triangulo triangulo1 = new Triangulo(Lector.leerDouble(),Lector.leerDouble(),Lector.leerDouble(),Lector.leerString(),Lector.leerString());
        System.out.println("perimetro: " + triangulo1.calcularPerimetro());
        System.out.println("area: " + triangulo1.calcularArea());
    }
    
}
