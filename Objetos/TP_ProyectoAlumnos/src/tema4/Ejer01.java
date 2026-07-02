
package tema4;


import PaqueteLectura.*;
public class Ejer01 {


    public static void main(String[] args) {
        // TODO code application logic here
        Circulo circulo1;
        Triangulo triangulo1;
        
        System.out.println("ingrese radio , CR y CL (en ese orden) del circulo : ");
        circulo1 = new Circulo(Lector.leerDouble(),Lector.leerString(),Lector.leerString());
        System.out.println("ingrese lado 1 , lado 2 , lado 3 , CR y CL del triangulo(en ese orden ) : ");
        triangulo1 = new Triangulo(Lector.leerDouble(),Lector.leerDouble(),Lector.leerDouble(),Lector.leerString(),Lector.leerString());
        
        System.out.println("caracteristicas del circulo: ");
        System.out.println(circulo1.toString());
        System.out.println("caracteristicas del triangulo ");
        System.out.println(triangulo1.toString());
        
        triangulo1.despintar();
        System.out.println("triangulo al ser despintado: ");
        System.out.println("CL: ");
        System.out.println(triangulo1.getColorLinea());
        System.out.println("CR: ");
        System.out.println(triangulo1.getColorRelleno());
        
        
        
        
        
    }
    
}
