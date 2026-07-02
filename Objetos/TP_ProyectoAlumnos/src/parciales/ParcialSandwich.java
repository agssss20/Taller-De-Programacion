
package parciales;

import PaqueteLectura.*;
public class ParcialSandwich {


    public static void main(String[] args) {
        // TODO code application logic here
        Pan pan1 = new Pan("Baguette",200.5,"Premium");
        Ingrediente ingre1 = new Ingrediente("Jamon",34.5,"B");
        Ingrediente ingre2 = new Ingrediente("Queso",50.5,"A");
        Sandwich sandwich1 = new Sandwich("Hola",pan1,4);
        sandwich1.agregarIngrediente(ingre1);
        sandwich1.agregarIngrediente(ingre2);
        
        System.out.println("Sandwich: " + sandwich1.toString());
    }
    
}
