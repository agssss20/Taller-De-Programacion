
package parciales;


//vector de 4 posiciones ////  clases: libreria , caja , ticket
//libreria:nombre,num de venta actual , info de las cajas
//caja: si esta disponible , un num maximo de tickets con su info
//ticket: numero , DNI cliente , cant libros comprados , monto abonado , medio de pago(credito,debito,efectivo) 
//no se deberia usar alguna clase abstracta ni superclase
import PaqueteLectura.*;
public class Parcial1Libreria {

    

    public static void main(String[] args) {
        
        
        Libreria libreria1 = new Libreria("agus",4);
        for(int i=1;i<5;i++){//realizo la prueba por eso inicializo el i en 1 hasta 4
          libreria1.agregar(i, 47333,45.15 ,"efectivo",4);
        }
        int n;
        System.out.println("ingrese un valor : ");
        n = Lector.leerInt();
        libreria1.disponibilidad(n);    
        libreria1.agregar(3, 56677,55.15 ,"debito",8);//verifico si mi maximo funciona
        System.out.println("ticket con mayor monto: "  + libreria1.recorrerCaja().toString());
        System.out.println(libreria1.toString());
        
        
    }
    
}
