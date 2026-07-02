
package Finales;


public class Hospital {
    private String nombre;
    private String direccion;
    private Cama[][] camas;

    public Hospital(String nombre, String direccion) {
        this.nombre = nombre;
        this.direccion = direccion;
        this.camas = new Cama[10][20];
        inicializarMatriz( 10, 20);
    }
    
    public void inicializarMatriz(int a , int b){
        int aux = 1 ;
        for(int i = 0; i< a;i++){
            for(int j=0; j<b ;j++){
                this.camas[i][j] = new Cama(aux,false,null);
                aux++;
            }
        }
    }
    
    public void ingresarPaciente(Paciente pac, int numPiso , int numCama){
        if(this.camas[numPiso-1][numCama-1].isOcupada()==false){
            this.camas[numPiso-1][numCama-1].setOcupada(true);
            this.camas[numPiso-1][numCama-1].setPaciente(pac);
        }
    }
    
    public void darAlta(int dni){
        int j = 0;
        int i= 0;
        boolean esta = false;
        while((i < 10)&&(!esta)){
            while((j < 20)&&(!esta)){
                if(this.camas[i][j].getPaciente().getDni() == dni){
                    this.camas[i][j].setOcupada(false);
                    this.camas[i][j].setPaciente(null);
                    this.camas[i][j].setCant(0);
                    esta = true;
                }
               j++;
            }
            j = 0;
            i++;
        }
    }
    
    public void incrementarDia(){
        for(int i = 0; i< 10;i++){
            for(int j=0; j<20 ;j++){
                if(this.camas[i][j].isOcupada()==true){
                    this.camas[i][j].setCant(this.camas[i][j].getCant() + 1);
                }
            }
        }
    }
    
    public int cantPisos(){
       int aux = 0 ;
       int aux2= 0;
        for(int i = 0; i< 10;i++){
            for(int j=0; j<20 ;j++){
                if(this.camas[i][j].isOcupada()==true){
                    aux2++;
                }
            }
            if(aux2 == 20){
                 aux++;
             aux2 =0;
        }
        }
        return aux;// cantidad de pisos llenos
    }
    
    
}
