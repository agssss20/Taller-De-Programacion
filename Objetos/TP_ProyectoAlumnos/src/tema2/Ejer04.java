
package tema2;


import PaqueteLectura.*;
public class Ejer04 {


    public static void main(String[] args) {
        
         GeneradorAleatorio.iniciar();
        int dia = 5;
        int turno = 8;
        int entrevistados = 0; //se usara como una variable para evitar pasar de los 40 entrevistados//
        
        Persona [][] entrevistado = new Persona [dia][turno];// matriz de tipo persona
        int [] vecDiml = new int [dia];//es como un vector contador, guardo en dia la cant de turnos
        
        int i;
        for(i=0;i < dia;i++){
            vecDiml[i] = 0;
        }
        
        String nombre = GeneradorAleatorio.generarString(5);
        //con !nombre.equals("ZZZ") hago que pare cuando el nombre sea igual a ZZZ
        //con (entrevistados < (dia * turno) hago que no se pase de las 40 personas
        int diaSelec;
        while(!nombre.equals("ZZZ")&&(entrevistados < (dia * turno))){
          //ingreso un dia , verifico si hay lugar disponible y lo coloco en la matriz , si no informo que no hay mas lugar
          System.out.println("ingrese un dia para anotarse(del 1 al 5): ");
          diaSelec = Lector.leerInt();
          //pregunto si la cantidad que esta en mi vector es menor a la cantidad de turnos para saber si hay espacio
          if(vecDiml[diaSelec-1] < turno){
            entrevistado[diaSelec-1][vecDiml[diaSelec-1]++]= new Persona(nombre,GeneradorAleatorio.generarInt(100),GeneradorAleatorio.generarInt(100));
            entrevistados++;
          }else
              System.out.println("no hay mas turnos para el dia: " + diaSelec);
          nombre = GeneradorAleatorio.generarString(5);
        }
        
        for(int a=0;a < dia;a++){//genero variables contadoras que solo existen en el for
          System.out.println("-------------");
          for(int b=0;b < vecDiml[a]; b++){
            System.out.println("dia: " + (a+1) + " turno: " + (b+1) + " nombre persona: " + entrevistado[a][b].getNombre());
          }
          System.out.println("-------------");
          System.out.println("para el dia: " + (a+1) + " hubo: " + vecDiml[a] + " inscriptos al casting");
        }
    }
}
    
