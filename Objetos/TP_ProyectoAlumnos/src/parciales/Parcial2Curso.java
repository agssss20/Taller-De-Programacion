
package parciales;


import PaqueteLectura.*;
public class Parcial2Curso {


    public static void main(String[] args) {
        
        GeneradorAleatorio.iniciar();
        Alumno alu1 = new Alumno(4556,"ap","La Plata");
        Alumno alu2 = new Alumno(55555,"gg","San Telmo");
        
        Turno turno1 = new Turno("tp",1,4,2);
        Turno turno2 = new Turno("ag",1,4,2);
        
        Curso curso1 = new Curso("hola",turno2,turno1);
        
        curso1.agregarAlumno(alu1);
        curso1.agregarAlumno(alu2);
        
        System.out.println(curso1);
       
    }
    
}
