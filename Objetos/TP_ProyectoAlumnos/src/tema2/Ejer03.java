
package tema2;
import PaqueteLectura.*;


public class Ejer03 {


    public static void main(String[] args) {
        
        GeneradorAleatorio.iniciar();
        int dia = 5;
        int turno = 8;
        int entrevistados = 0; //se usara como una variable para evitar pasar de los 40 entrevistados//
        int aux =  0;//variable auxiliar para los dias
        
        Persona [][] entrevistado = new Persona [dia][turno];// matriz de tipo persona
        int [] vecDiml = new int [dia];//es como un vector contador , guardo en dia la cant de turnos
        
        int i;
        for(i=0;i < dia;i++){
            vecDiml[i] = 0;
        }
        
        String nombre = GeneradorAleatorio.generarString(5);
        //con !nombre.equals("ZZZ") hago que pare cuando el nombre sea igual a ZZZ , esta mal usar == ya que eso seria preguntar por su lugar en memoria
        //con (entrevistados < (dia * turno) hago que no se pase de las 40 personas
        while(!nombre.equals("ZZZ")&&(entrevistados < (dia * turno))){
          //acomodo a las persona segun su dia y turno usando el vectorDiml y las voy agregando
          entrevistado [aux][vecDiml[aux]++] = new Persona (nombre,GeneradorAleatorio.generarInt(100),GeneradorAleatorio.generarInt(100));
          //verifico las personas en su turno y dia ,  dejo que no se pasen del dia 4 , ni de los  8 turnos
          if(vecDiml[aux] == turno && aux < (dia))// pongo -1 ya que si no serian 5 en vez de 4 y en mi vector hay del 0 al 4
              aux++;//paso otro dia , esto quiere decir que ya hubo 8 entrevistados ese dia (limite)
          nombre = GeneradorAleatorio.generarString(5);
          entrevistados++; 
        }
        
        for(int a=0;a < aux;a++){//genero variables contadoras que solo existen en el for
          for(int b=0;b < vecDiml[a]; b++){
            System.out.println("dia: " + (a+1) + " turno: " + (b+1) + " nombre persona: " + entrevistado[a][b].getNombre());
          }
        }
    }
    
}
