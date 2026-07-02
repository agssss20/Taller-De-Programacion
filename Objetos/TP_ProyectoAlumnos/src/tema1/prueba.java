
package tema1;


import PaqueteLectura.*;
public class prueba {


    public static void main(String[] args) {
         GeneradorAleatorio.iniciar();
         int dimPiso = 8;
         int dimOficina = 4;
         int [][] edificio = new int [dimPiso][dimOficina];
         int i, j;
         //Java inicializa la matriz de int automaticamente, pero lo hago igual.
         for(i = 0; i < dimPiso; i++) {
             for(j = 0; j < dimOficina; j++) {
                 edificio[i][j] = 0;
             }
         }
         //System.out.println("Ingrese el numero de piso: ");
         //int piso = Lector.leerInt();
         int piso = GeneradorAleatorio.generarInt(9)+1;
         while(piso != 9) {
             //System.out.println("Ingrese el numero de oficina: ");
             int oficina = GeneradorAleatorio.generarInt(4)+1;
             //System.out.println((piso-1) + " " + (oficina-1));
             edificio[piso-1][oficina-1]++;
             //System.out.println("Ingrese el numero de piso: ");
             piso = GeneradorAleatorio.generarInt(9)+1; 
         }
         for (i=0; i<dimPiso; i++) {
             System.out.println("-------------");
             System.out.println(i);
             for(j=0; j<dimOficina; j++)
                  System.out.print(edificio[i][j] + " | ");
        }     
    }
    
}
