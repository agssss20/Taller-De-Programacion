
package tema4;


import PaqueteLectura.*;
public class Ejer03 {


    public static void main(String[] args) {
        
        Trabajador trabajador1;
        Persona persona1;
        GeneradorAleatorio.iniciar();
        trabajador1 = new Trabajador(GeneradorAleatorio.generarString(5),GeneradorAleatorio.generarInt(5),GeneradorAleatorio.generarInt(5),GeneradorAleatorio.generarString(5));
        persona1 = new Persona(GeneradorAleatorio.generarString(5),GeneradorAleatorio.generarInt(5),GeneradorAleatorio.generarInt(5));
        System.out.println(trabajador1.toString());
        System.out.println(persona1.toString());
    }
    
}
