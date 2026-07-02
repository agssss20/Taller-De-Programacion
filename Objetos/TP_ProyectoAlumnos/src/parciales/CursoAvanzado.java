
package parciales;


public class CursoAvanzado extends Curso2{
    private String descripcion;

    public CursoAvanzado(String unaDescripcion, String unNom, double unC, int unM, String unaF) {
        super(unNom, unC, unM, unaF);
        this.descripcion = unaDescripcion;
    }

    public String getDescripcion() {
        return descripcion;
    }
    
    
    
    
    
    
}
