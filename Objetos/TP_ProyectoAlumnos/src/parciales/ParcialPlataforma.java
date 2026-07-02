
package parciales;


public class ParcialPlataforma {


    public static void main(String[] args) {
        // TODO code application logic here
        Plataforma plat1 = new Plataforma("ag",4,5);
        
        Estreno estre1 = new Estreno("pp","serie",45.6,45);
        
        plat1.agregarEstreno(estre1,1);
        plat1.agregarEstreno(estre1,2);
        plat1.agregarEstreno(estre1,2);
        
        
        System.out.println(plat1.toString());
    }  
    
}
