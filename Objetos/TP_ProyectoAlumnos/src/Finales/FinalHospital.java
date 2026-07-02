
package Finales;


import PaqueteLectura.*;
public class FinalHospital {


    public static void main(String[] args) {
        
        Hospital hos = new Hospital("as","32");
        
        Paciente pa1 = new Paciente(31,"ag","Ospe");
        Paciente pa2 = new Paciente(31,"ag","Ospe");
        Paciente pa3 = new Paciente(31,"ag","Ospe");
        Paciente pa4 = new Paciente(31,"ag","Ospe");
        Paciente pa5 = new Paciente(31,"ag","Ospe");
        
        hos.ingresarPaciente(pa1, 1, 1);
        hos.ingresarPaciente(pa2, 2, 1);
        hos.ingresarPaciente(pa3, 3, 1);
        hos.ingresarPaciente(pa4, 4, 1);
        hos.ingresarPaciente(pa5, 5, 1);
        
        hos.incrementarDia();
        
        System.out.println("cant: " + hos.cantPisos());
        
        System.out.println("ingrese dni");
        int dni = Lector.leerInt();
        
        hos.darAlta(dni);
        
        
    }
    
}
