
package tema3;


public class Autor {
    private String nombre;
    private String biografia;
    private String origen;
            
         
    public Autor(String nombre , String biografia , String origen){
      this.nombre = nombre;
      this.biografia = biografia;
      this.origen = origen;
    }
    //declaro el constructor vacio y ademas debo modificar los datos por lo tanto todo debe estar publico
    public Autor(){
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getBiografia() {
        return biografia;
    }

    public void setBiografia(String biografia) {
        this.biografia = biografia;
    }

    public String getOrigen() {
        return origen;
    }

    public void setOrigen(String origen) {
        this.origen = origen;
    }
    
    @Override
    public String toString(){
      return nombre + " de origen " + origen + " con una biografia: " + biografia;
    }
}
