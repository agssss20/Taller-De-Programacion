
package tema2;


import PaqueteLectura.*;
public class Ejer04Arreglado {


    public static void main(String[] args) {
        // TODO code application logic here
        GeneradorAleatorio.iniciar();
        int i , j , d=5 , t=8;
        Persona [][] casting = new Persona[d][t];
        Persona p;
        
        for(i=0;i<d;i++){
          for(j=0;j<t;j++){
            casting [i][j]=null;
          }
        }
        int dia = 0 , turno;
        p = new Persona(GeneradorAleatorio.generarString(5),GeneradorAleatorio.generarInt(500),GeneradorAleatorio.generarInt(100));
        while((dia < 5)&&(!p.getNombre().equals("ZZZ"))){
          turno = 0;
          while((turno < 8)&&(!p.getNombre().equals("ZZZ"))){
            casting [dia][turno]=p;
            p=new Persona(GeneradorAleatorio.generarString(5),GeneradorAleatorio.generarInt(500),GeneradorAleatorio.generarInt(100));
            turno++;
          }
          dia++;
        }
        i=0;j=0;
        while(i<5){
          j=0;
          System.out.println("--------");
          System.out.println(" dia: " + (i+1));
          while((j<8)&&(casting[i][j]!=null)){
            System.out.println("turno: " + (j+1) );
            System.out.println("nombre de la persona: " + casting[i][j].getNombre());
            j++;
          }
        i++;
                }
    }
    
}
