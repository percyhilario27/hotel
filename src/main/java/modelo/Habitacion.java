package modelo;

public class Habitacion {
    private int nroHab;
    private String tipo;
    private double precioNoche;

    public Habitacion() {
    }

    public Habitacion(int nroHab, String tipo, double precioNoche) {
        this.nroHab = nroHab;
        this.tipo = tipo;
        this.precioNoche = precioNoche;
    }

    public int getNroHab() {
        return nroHab;
    }

    public void setNroHab(int nroHab) {
        this.nroHab = nroHab;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public double getPrecioNoche() {
        return precioNoche;
    }

    public void setPrecioNoche(double precioNoche) {
        this.precioNoche = precioNoche;
    }
}
