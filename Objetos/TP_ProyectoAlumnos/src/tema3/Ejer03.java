
package tema3;



import PaqueteLectura.*;
public class Ejer03 {


    
    public static void main(String[] args) {
        
        //en C se llamaria al nuevo constructor pasandole la dimf por parametro(20);
        Estanteria estante1 = new Estanteria();
        GeneradorAleatorio.iniciar();
        
        int i;
        for(i=0;i<10;i++){
          Autor unAutor = new Autor(GeneradorAleatorio.generarString(8),GeneradorAleatorio.generarString(10),GeneradorAleatorio.generarString(5));
          Libro libro = new Libro(GeneradorAleatorio.generarString(5),GeneradorAleatorio.generarString(4),GeneradorAleatorio.generarInt(4),unAutor,GeneradorAleatorio.generarString(4),GeneradorAleatorio.generarDouble(6));
          if(i == 5){
            libro.setTitulo("mujercitas");
          }
          estante1.agregarLibro(libro);
        }
        System.out.println("cantidad de libros en el estante");
        System.out.println(estante1.getCantLibros());
        System.out.println("mi estante esta lleno? ");
        System.out.println(estante1.estaLleno());
        System.out.println("nombre del autor mujercitas");
        System.out.println(estante1.devolverTitulo("mujercitas").getPrimerAutor().getNombre());
    }
    
}
