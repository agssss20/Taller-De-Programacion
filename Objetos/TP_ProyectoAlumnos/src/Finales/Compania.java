
package Finales;


public class Compania {
    private Poliza[][] seguros;
    private int tipos;
    private int cantPoli;

    public Compania(int tipos, int cantPoli) {
        this.tipos = tipos;
        this.cantPoli = cantPoli;
        this.seguros = new Poliza[tipos][cantPoli];
        inicializarMatriz(this.cantPoli,this.tipos);
    }
    
    public void inicializarMatriz(int cantPoli, int tipos){
        for(int i=0;i<tipos;i++){
        for(int j=0;j<cantPoli;j++){
            this.seguros[i][j] = null;
    }
    }
    }
    
    public void agregarPoliza(Poliza unaPoliza,int unRubro){
        boolean aux = false;
        int i =0;
        int j =0;
        while((i<tipos)&&(aux ==false)){
        while((j<cantPoli)&&(aux ==false)){
            if((unRubro == i)&&(this.seguros[i][j] == null)&&(aux == false)){
                this.seguros[i][j] = unaPoliza;
                System.out.println("se agrego con exito");
                aux = true;
            }
            j++;
        }
            i++;
        }
    }
   
    
    
    public String infoCliente(int unDni){
        String aux = "";
        for(int i=0;i<tipos;i++){
        for(int j=0;j<cantPoli;j++){
            if(this.seguros[i][j] != null){
            if(this.seguros[i][j].devolverCliente(unDni).getDni() == unDni){
                aux += this.seguros[i][j].toString();
            }
            }
    }
    }
        return aux;
    }
    
    public void aumentarCuotas(double unPorcentaje , int unRubro){
        for(int i=0;i<tipos;i++){
        for(int j=0;j<cantPoli;j++){
            if((i == unRubro)&&(this.seguros[i][j] != null)){
                this.seguros[i][j].aumentoPorcentual(unPorcentaje);
            }
    }
       }
    }
    
    public int cantidadAVencer(String fecha){
        int aux = 0;
        for(int i=0;i<tipos;i++){
        for(int j=0;j<cantPoli;j++){
            if(this.seguros[i][j] !=null){
            if(this.seguros[i][j].getFinDeC().equals(fecha)){
                aux++;
            }}
    }
       }
        return aux;
    }
    
}
