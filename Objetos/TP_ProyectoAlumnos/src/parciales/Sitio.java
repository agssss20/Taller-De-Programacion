
package parciales;


public abstract class Sitio {
    private String nombre;
    private String direccion;
    private int cantUsuarios;
    
    
    public Sitio(String unNom , String unaDire ){
        this.nombre = unNom;
        this.direccion = unaDire;
        this.cantUsuarios = 0;
      }

    public String getNombre() {
        return nombre;
    }

    public String getDireccion() {
        return direccion;
    }

    public int getCantUsuarios() {
        return cantUsuarios;
    }

    public void setCantUsuarios(int cantUsuarios) {
        this.cantUsuarios = cantUsuarios;
    }
    
    
    
    public abstract double cotizarSitio();

    @Override
    public String toString(){
      String aux = " ";
      aux +=  " nombre: " + this.nombre + " direccion: " + this.direccion + " cant usuarios: " + this.getCantUsuarios() + " cotizacion:  " + this.cotizarSitio() ;
      return aux;
    }
    
   
    
    
}
