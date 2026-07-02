
package tema3;

import PaqueteLectura.*;
public class Ejer02 {


    public static void main(String[] args) {
        
        Autor unAutor = new Autor(GeneradorAleatorio.generarString(8),GeneradorAleatorio.generarString(10),GeneradorAleatorio.generarString(5));
        Autor unAutor2 = new Autor(GeneradorAleatorio.generarString(8),GeneradorAleatorio.generarString(10),GeneradorAleatorio.generarString(5));
        
        Libro libro1 = new Libro("Java: A Beginner's Guide",   
                                 "Mcgraw-Hill", 2014,   
                                 unAutor, "978-0071809252", 21.72);
        Libro libro2 = new Libro("Learning Java by Building Android Games",  
                              "CreateSpace Independent Publishing", 
                               unAutor2, "978-1512108347");
        
        System.out.println(libro1.toString());
        System.out.println(libro2.toString());
        System.out.println("precio del libro2: " + libro2.getPrecio());
        System.out.println("año de edicion del libro2 : " + libro2.getAñoEdicion());
        System.out.println(libro1.getPrimerAutorBiografia());
        System.out.println(libro1.getPrimerAutorNombre());
        System.out.println(libro1.getPrimerAutorOrigen());
        System.out.println(libro2.getPrimerAutorBiografia());
        System.out.println(libro2.getPrimerAutorNombre());
        System.out.println(libro2.getPrimerAutorOrigen());
    }
    
}
