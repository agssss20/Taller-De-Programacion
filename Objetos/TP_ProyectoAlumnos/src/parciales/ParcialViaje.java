
package parciales;


public class ParcialViaje {


    public static void main(String[] args) {
        // TODO code application logic here
        Minibus min1 = new Minibus("AB123CD",20);
        Minibus min2 = new Minibus("AB456CD",28);
        
        Alumno2 alu1 = new Alumno2(4555,"san patri",65775,"Ospe");
        Alumno2 alu2 = new Alumno2(3666,"san mauro",46456,"Ospe");
       
        Viaje viaje1 = new Viaje("ag","25/10/2024","mardel",min1,min2);
        
        viaje1.llenarBus(alu1);
        viaje1.llenarBus(alu2);
        viaje1.llenarBus(alu2);
        
        viaje1.recorrerYCambiar(5, 4555);
        
        System.out.println(viaje1.toString());
        
        
        
        
    }
    
}
