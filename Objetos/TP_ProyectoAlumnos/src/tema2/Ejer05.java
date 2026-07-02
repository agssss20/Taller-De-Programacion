
package tema2;


import PaqueteLectura.*;
public class Ejer05 {

    public static void main(String[] args) {
        
        GeneradorAleatorio.iniciar();
        int DF = 20;    
        Partido [] vec = new Partido [DF];// de 0 a 19
        
        int dimL = 0;
        String nombreV = GeneradorAleatorio.generarString(5);
        
        while((!nombreV.equals("ZZZ")&&(dimL < DF))){
          //nombreL = GeneradorAleatorio.generarString(5);
          System.out.println("ingrese un equipo Local: ");
          vec[dimL++]= new Partido(Lector.leerString(),nombreV,GeneradorAleatorio.generarInt(7),GeneradorAleatorio.generarInt(7));
          nombreV = GeneradorAleatorio.generarString(5);
        }
        int cant = 0;
        int cantGoles = 0;
        
        for(int j=0;j < dimL;j++){
          System.out.println(vec[j]);
          if(vec[j].getGanador().equals("River"))
              cant++;
          if(vec[j].getLocal().equals("Boca"))
              cantGoles += vec[j].getGolesLocal();
        }
        
        System.out.println("River gano: " + cant + " partidos " + " Boca metio en total: " + cantGoles + " goles de local ");
    }
    
}
