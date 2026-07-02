
package tema3;


import PaqueteLectura.*;
//clase cliente = clase persona
public class Ejer04 {


    public static void main(String[] args) {
        // TODO code application logic here
        Hotel hotel1 = new Hotel(15);
        int i;
        int numHab = 1;
        for(i=0;i<8;i++){
          Cliente c = new Cliente(GeneradorAleatorio.generarString(5),GeneradorAleatorio.generarInt(50)+100,GeneradorAleatorio.generarInt(100));
          hotel1.agregarCliente(c,numHab);
          numHab += 2;//aumento el numero de habitaciones
        }
        System.out.println("hotel: ");
        System.out.println(hotel1.toString());
        System.out.println("aumento de precios: ");
        hotel1.aumentarPrecios(100.10);
        System.out.println(hotel1.toString());
    }
    
}
