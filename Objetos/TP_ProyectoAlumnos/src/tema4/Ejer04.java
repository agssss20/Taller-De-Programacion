
package tema4;


import PaqueteLectura.*;
public class Ejer04 {


    public static void main(String[] args) {
        
        GeneradorAleatorio.iniciar();
        Estacion2 est1 = new Estacion2("La Plata", -34.921, -57.955);
        Estacion2 est2 = new Estacion2("Mar del Plata", -38.002, -57.556);
        
        SistAnual sistAnual = new SistAnual(2021, 3 ,est1);
        SistMensual sistMensual = new SistMensual(2020 , 4 ,est2);
        
        
        //hay que setear todas las temperaturas
        sistAnual.setTemp(1,2021,150);
        sistMensual.setTemp(5,2022,120);
        
        System.out.println(sistAnual);
        System.out.println(sistAnual.mayorTemp());
        
        System.out.println(sistMensual);
        System.out.println(sistMensual.mayorTemp());
        
    }
    
}
