
package tema1;

import PaqueteLectura.*;
/*import PaqueteLectura.Lector;*/
public class Ej04 {

    public static void main(String[] args) {
        // TODO code application logic here
        GeneradorAleatorio.iniciar();
        int dimPiso = 8;
        int dimOficina = 4;
        int [][] edificio = new int [dimPiso][dimOficina];
        int i,j;
        //Java inicializa las variables automaticamente pero lo hago igual
        for(i=0;i<dimPiso;i++){
            for(j=0;j<dimOficina;j++){
                edificio[i][j]=0;
            }
        }
        System.out.println("ingrese numero de piso: ");
        int piso = Lector.leerInt();
        while(piso != 9){
          System.out.println("ingrese numero de oficina: ");
          int oficina = Lector.leerInt();
          edificio[piso-1][oficina-1]++;//si el cleinte me pone 1 le pongo en 0 ya que el solo sabe que existe de 1 a 8 y no de 0 a 7
          System.out.println("ingrese numero de piso: ");
          piso = Lector.leerInt();
        }
        for(i=0;i<dimPiso;i++){
          System.out.println("------");
          System.out.println("piso: " + (i+1));// con (i+1)hago que se me imprima de 1 a 8
          for(j=0;j<dimOficina;j++){
              System.out.print("oficina: " + (j+1) + " cant: ");
              System.out.print(edificio[i][j] + " | " );
          }
        }
    }  
}
