
package parciales;


public class ParcialProgramador {

    public static void main(String[] args) {
        // TODO code application logic here
        //no me imprime null si no hay programadores disponibles
        ProgramadorLider prog = new ProgramadorLider("pp",45.5,250,"Java",5,6);
        Empresa empresa1 = new Empresa("ag",prog,5);
        Programador prog1 = new Programador("pg",45.5,250,"Java");
        Programador prog2 = new Programador("pj",45.5,250,"Java");
        
        empresa1.agregarProg(prog1);
        empresa1.agregarProg(prog2);
        
        empresa1.aumentarSueldo(1000);
        
        System.out.println(empresa1.toString());
    }
    
}
