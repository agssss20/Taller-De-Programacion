
package parciales;

public class ParcialSitiosWeb {

    public static void main(String[] args) {
        // TODO code application logic here
        Torneo torneo1 = new Torneo("ag",4,4.5,5.5);
        Torneo torneo2 = new Torneo("aa",4,4.5,5.5);
        
        SitioProfesional sitio1 = new SitioProfesional("pp","calle3",3);
        SitioAmateur sitio2 = new SitioAmateur("ap","calle2");
        
        sitio1.registrarSitioProfesional(torneo1);
        sitio1.registrarSitioProfesional(torneo2);
        sitio2.registrarTorneoAmateur(1);
        
        System.out.println(sitio1.toString());
        System.out.println(sitio2.toString());
        
        
        
    }
    
}
