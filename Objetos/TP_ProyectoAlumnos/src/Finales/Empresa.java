
package Finales;


public class Empresa {
    private String nombre;
    private String direccion;
    private int cantOfis;
    private Oficina[][] oficinas;

    public Empresa(String nombre, String direccion) {
        this.cantOfis =0;
        this.nombre = nombre;
        this.direccion = direccion;
        this.oficinas = new Oficina[3][10];
        inicializarMatriz(3,10);
    }
    
    public void inicializarMatriz(int piso , int oficinas){
        for(int i=0;i<piso;i++){
            for(int j=0;j<oficinas;j++){
                this.oficinas[i][j] = new Oficina(null);//le paso el contructor con null
            }
        }
    }
    
    
    public void realizarAlquiler(Persona per ,double montoD, int numPiso , int numOfi){
        if(this.oficinas[numPiso-1][numOfi-1].isAlquilada() == false){
            this.oficinas[numPiso-1][numOfi-1].setAlquilada(true);
            this.oficinas[numPiso-1][numOfi-1].setPersona(per);
            this.oficinas[numPiso-1][numOfi-1].getPersona().setMonto(montoD);
        }
    }
    
    public void liberarOficina(String dni){
        int i = 0;
        int j = 0;
        while((i<3)&&(this.oficinas[i][j].getPersona() != null)){
            while((j<10)&&(this.oficinas[i][j].getPersona() != null)){
                if(this.oficinas[i][j].getPersona().getDni().equals(dni)){
                    this.oficinas[i][j].setPersona(null);
                    this.oficinas[i][j].setAlquilada(false);
                }
                j++;
            }
            i++;
        }
    }
    
    public void incrementarMonto(){
        double aux = 1.00;// es 1.00 porque lo multiplico por queda igual el monto y le multiplico el 0.05 
        for(int i =0;i<3;i++){
            aux += 0.05;
            for(int j =0;j<10 ; j++){
                if(this.oficinas[i][j].isAlquilada() == true){
                    this.oficinas[i][j].getPersona().setMonto(this.oficinas[i][j].getPersona().getMonto() * aux);
                }
            }
        }
    }
    
    public int devolverCantOficinas(int numPiso){
        int aux =0;
        for(int i =0;i<10;i++){
            if(this.oficinas[numPiso-1][i].isAlquilada()){
                aux++;
            }
        }
        return aux;
    }
    
}
