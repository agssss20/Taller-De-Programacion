
package tema1;


import PaqueteLectura.*;
public class Ej05 {

    public static void main(String[] args) {
        // TODO code application logic here
        GeneradorAleatorio.iniciar();
        int dimAspecto = 4;
        int dimCliente = 5;
        int [][] restaurante = new int [dimCliente][dimAspecto];
        int i,j;
        //System.out.println("Clasifique los aspectos segun su codigo del 1 al 10:0)a. 1)c. 2)p. 3)am. ");
        for(i=0;i<dimCliente;i++)
            for(j=0;j<dimAspecto;j++){
              //System.out.println("clasifique el aspecto : " + j);
              //restaurante[i][j] = Lector.leerInt();
              restaurante[i][j] = (GeneradorAleatorio.generarInt(10)+1);//va de  1 a 10
            }
        for(i=0;i<dimCliente;i++){
          System.out.println("------");
          System.out.println("Cliente: " + i + " . ");
          for(j=0;j<dimAspecto;j++){
              System.out.print("Aspecto: " + j + " . ");
              System.out.println(restaurante[i][j] + " | ");
          }
        }
        double [] promedio = new double [dimAspecto];
        double prom;
        for(j=0;j<dimAspecto;j++){
          prom = 0;
          for(i=0;i<dimCliente;i++)
              prom += restaurante[i][j];
          promedio[j] = prom/dimAspecto;
        }
        System.out.println("------");
        for(i=0;i<dimAspecto;i++)
            System.out.println("el promedio del aspecto: " + i + " es " + promedio[i]);
    }
    
}
