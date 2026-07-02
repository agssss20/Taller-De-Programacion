
package tema3;


import tema3.Libro;
public class Estanteria {
    private int cantLibros;
    private int maximo = 20;
    private Libro[] libros;
    
    public Estanteria(){
      this.cantLibros = 0;
      libros = new Libro[maximo];//Java pone todas las posiciones en null,hasta que haya un new Libro[pos]
    }
    
    public Estanteria(int n){
      this.cantLibros = 0;
      maximo = n;
      libros = new Libro[n];
    }

    public int getCantLibros() {
        return cantLibros;
    }

   public boolean estaLleno(){
      return maximo == cantLibros;
   }

   //creo un modulo el cual chequea que la estateria no este llena con el modulo estaLleno
   public boolean agregarLibro(Libro libro1){
     if(!estaLleno()){
       libros[cantLibros++]= libro1;
       return true;
     }
     return false;
    }
   
   public Libro devolverTitulo(String titulo1){
     int aux =0;
     while((aux < cantLibros)&&(!titulo1.equals(this.libros[aux].getTitulo()))){
       aux++;
     }
       if(aux < cantLibros){
         return libros[aux];
       }
       else
           return null;
   }
}
