
package parciales;


public class ParcialSuper {


    public static void main(String[] args) {
        // TODO code application logic here
        Supermercado super1 = new Supermercado("ag","calle Benitez",4,4);
        
        Producto pro1 = new Producto(4,"ap","M",4,4.5);
        Producto pro2 = new Producto(4,"pp","M",4,5.0);
        
        super1.agregarProducto(pro1,1,1);
        super1.agregarProducto(pro1,1,2);
        super1.agregarProducto(pro2,2,1);
        
        System.out.println(super1.toString());
    }
    
}
