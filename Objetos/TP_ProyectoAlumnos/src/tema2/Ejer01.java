
package tema2;



import PaqueteLectura.*;
public class Ejer01 {


    public static void main(String[] args) {
        
        Persona per = new Persona();//genero una variable usando el objeto(es como un registro) para insertar valores
        System.out.println("ingrese un nombre: ");
        per.setNombre(Lector.leerString());
        System.out.println("ingrese un dni: ");
        per.setDNI(Lector.leerInt());
        System.out.println("ingrese una edad: ");
        per.setEdad(Lector.leerInt());
        System.out.println(per.toString());//uso toString para que se me genere un msj con todos los datos generados
        
        //otra forma de ingresar datos en un objeto
        Persona per2 = new Persona(Lector.leerString() , Lector.leerInt() , Lector.leerInt());
        System.out.println(per2.toString());
        
    }
    
}
