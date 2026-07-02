
/*package tema1;

public class Ej01Tabla2 {

    /**
     * Carga un vector que representa la tabla del 2
     */
    /*public static void main(String[] args) {
        int DF=11;  
        int [] tabla2 = new int[DF]; // indices de 0 a 10
        int i;
        for (i=0;i<DF;i++) 
            tabla2[i]=2*i;
        System.out.println("2x" + "5" + "="+ tabla2[5]);

    }
    
}
*/

package tema1;

import PaqueteLectura.GeneradorAleatorio;
public class Ej01Tabla2 {

    /**
     * Carga un vector que representa la tabla del 2
     */
    public static void main(String[] args) {
        GeneradorAleatorio.iniciar();
        int DF=11;  
        int [] tabla2 = new int[DF]; // indices de 0 a 10
        int num = GeneradorAleatorio.generarInt(12);//va de 0 a 11
        
        for (int i=0;i<DF;i++) 
            tabla2[i]=2*i;//multiplico mi num de indice por 2
        
        while(num != 11){
           System.out.println("2x" + num + "="+ tabla2[num]);
           num= GeneradorAleatorio.generarInt(12);
        }

    }
    
}