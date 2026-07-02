
package Finales;

import java.util.Scanner;
public class Final1Universidad {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        
        Scanner s = new Scanner(System.in);
        
        Universidad uni = new Universidad(1000);
        
        //"jjj","dasd","3424",10
        System.out.println("ingrese nombre");
        String nombre = s.nextLine();
        System.out.println("ingrese apellido");
        String apellido = s.nextLine();
        System.out.println("ingrese num de legajo");
        String legajo = s.nextLine();
        System.out.println("ingrese maximo de examenes");
        int max = s.nextInt();
        
        
        Alumno alu1 = new Alumno(nombre,apellido,legajo,max);
        Alumno alu2 = new Alumno("iii","dd","34",10);
        

        
        Examen ex1 = new Examen("Marzo",2020,5,"escrito");
        Examen ex2 = new Examen("Marzo",2020,6,"escrito");
        Examen ex3 = new Examen("Marzo",2020,7,"escrito");
        Examen ex4 = new Examen("Marzo",2020,8,"escrito");

        
        uni.agregarAlumno(alu2);
        uni.agregarAlumno(alu1);
        
        uni.agregarExamenLegajo("3424",ex4);
        uni.agregarExamenLegajo("3424",ex3);
        uni.agregarExamenLegajo("34",ex2);
        uni.agregarExamenLegajo("34",ex1);
        
        
        System.out.println("cant examenes " + uni.cantExa("Marzo",2020,"escrito"));
        System.out.println(uni.mejorPromedio().toString() + " es el que tiene mejor promedio");
        
        s.close();
        //sout + tab 
        System.out.println("");
    }
    
}
