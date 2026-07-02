
package tema2;


import PaqueteLectura.*;
public class Ejer02 {


    public static void main(String[] args) {
        
        GeneradorAleatorio.iniciar();
        int df = 15;
        int diml = 0;// uso dimension logica ya que puede ser que no se llenen todos los lugares de mi vector
        Persona [] vec = new Persona [df];//genero un vector de tipo objeto(registro en idioma Pascal)
        int edad = GeneradorAleatorio.generarInt(100);
        int dni;
        while(edad != 0 && diml < df){
          String nombre = GeneradorAleatorio.generarString(5);
          dni = GeneradorAleatorio.generarInt(100);
          vec [diml] = new Persona(nombre , dni , edad);
          System.out.println(vec[diml].toString());
          diml++;
          edad = GeneradorAleatorio.generarInt(100);
        }
        int contador = 0;
        int minimo = 9999;
        Persona menor = null;// es null ya que me pide un objeto
        for(int i=0;i<diml;i++){
          if(vec[i].getEdad() > 65)//accedo al campo edad con .getDato()
              contador++;
          if(vec[i].getDNI() < minimo){
              minimo = vec[i].getDNI();
              menor = vec[i];
            }}
        System.out.println("cant personas con mas de 65 años: " + contador);
        if(menor != null){
          System.out.println(menor.toString());
        }else{
          System.out.println("no existe tal dato");
        }
       
    }
    
}
