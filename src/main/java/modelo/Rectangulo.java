package modelo;
/*
* Autores: Dilan Salazar, Alexis González
* Fecha: 25/11/2025
* Descripcion: Creacion de la clase rectangulo*/
public class Rectangulo {
    private int base;
    private int altura;

    public Rectangulo() {
    }

    public Rectangulo(int base, int altura) {
        this.base = base;
        this.altura = altura;
    }

    public int getBase() {
        return base;
    }

    public void setBase(int base) {
        this.base = base;
    }

    public int getAltura() {
        return altura;
    }

    public void setAltura(int altura) {
        this.altura = altura;
    }

    public double getArea(){
        return altura*base;
    }

}