
package Finales;


public class Poliza {
    private double monto;
    private double valorCMensual;
    private boolean vigente;
    private String fecha;
    private String finDeC;
    private Cliente cliente;

    public Poliza(double monto, double valorCMensual, boolean vigente, String fecha, String finDeC, Cliente cliente) {
        this.monto = monto;
        this.valorCMensual = valorCMensual;
        this.vigente = vigente;
        this.fecha = fecha;
        this.finDeC = finDeC;
        this.cliente = cliente;
    }
    
    public Cliente devolverCliente(int dni){
        if(dni == this.cliente.getDni()){
            return this.cliente;
        }
        return null;
    }

    private void setValorCMensual(double valorCMensual) {
        this.valorCMensual = valorCMensual;
    }

    public double getValorCMensual() {
        return valorCMensual;
    }

    public String getFecha() {
        return fecha;
    }

    public String getFinDeC() {
        return finDeC;
    }
    
    
    
    public void aumentoPorcentual(double porcentaje){
        double aux = this.getValorCMensual();
        this.setValorCMensual(aux + (aux * porcentaje));
    }
    
    

    @Override
    public String toString() {
        return "Poliza{" + "monto=" + monto + ", valorCMensual=" + valorCMensual + ", vigente=" + vigente + ", fecha=" + fecha + ", finDeC=" + finDeC + '}';
    }
    
    
    
    
}
