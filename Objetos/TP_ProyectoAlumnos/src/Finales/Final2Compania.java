
package Finales;


public class Final2Compania {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO code application logic here
        Compania com = new Compania(10,200);
        
        Cliente cli = new Cliente(1,"asd","ada");
        
        Poliza pol = new Poliza(30,30,true,"324","243",cli);
        Poliza po2 = new Poliza(30,30,true,"324","243",cli);
        Poliza po3 = new Poliza(30,30,true,"324","243",cli);
        Poliza po4 = new Poliza(30,30,true,"324","243",cli);
        Poliza po5 = new Poliza(30,30,true,"324","243",cli);
        
        
        com.agregarPoliza(pol, 0);
        com.agregarPoliza(po2, 0);
        com.agregarPoliza(po3, 0);
        com.agregarPoliza(po4, 0);
        com.agregarPoliza(po5, 0);
        
        
        System.out.println(com.infoCliente(1).toString());
        
        com.aumentarCuotas(1.11, 0);
        
        System.out.println(com.cantidadAVencer("243"));
    }
    
}
