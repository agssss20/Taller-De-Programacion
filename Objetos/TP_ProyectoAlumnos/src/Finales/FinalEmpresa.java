
package Finales;


import PaqueteLectura.*;
public class FinalEmpresa {

    public static void main(String[] args) {
        
        
        Empresa empre = new Empresa("ag","24sa");
        
        Persona per = new Persona("as","23213");
        
        empre.realizarAlquiler(per,1,1,1);
        empre.realizarAlquiler(per,1,2,1);
        empre.realizarAlquiler(per,1,3,1);
        
        empre.incrementarMonto();
        
        System.out.println("cant oficinas piso 3: " + empre.devolverCantOficinas(3));
        
        System.out.println("ingrese dni a buscar: ");
        String dni = Lector.leerString();
        
        empre.liberarOficina(dni);
        
        
        
    }
    
}
