
package tema4;


import PaqueteLectura.*;
public class Ejer02 {


    public static void main(String[] args) {
        
        GeneradorAleatorio.iniciar();
        Entrenador entrenador1 ;
        Jugador jugador1;
        jugador1 = new Jugador(10,25,"Carlitos",1000,4);
        entrenador1 = new Entrenador(8,"Sabello",2000,10);
        
        System.out.println(jugador1.toString());
        System.out.println(entrenador1.toString());
    }
    
}
