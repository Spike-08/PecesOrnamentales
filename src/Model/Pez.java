package Model;

import java.util.Date;

public class Pez {
	private int id;
	private Especie especie = new Especie();
	private String nombreComun;
	private double precio;
	private int stock;
	
	

	public Pez() {
		super();
	}

	public Pez(int id, Especie especie, String nombreComun, double precio, int stock) {
		super();
		this.id = id;
		this.especie = especie;
		this.nombreComun = nombreComun;
		this.precio = precio;
		this.stock = stock;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public Especie getEspecie() {
		return especie;
	}

	public void setEspecie(Especie especie) {
		this.especie = especie;
	}

	public String getNombreComun() {
		return nombreComun;
	}

	public void setNombreComun(String nombreComun) {
		this.nombreComun = nombreComun;
	}

	public double getPrecio() {
		return precio;
	}

	public void setPrecio(double precio) {
		this.precio = precio;
	}

	public int getStock() {
		return stock;
	}

	public void setStock(int stock) {
		this.stock = stock;
	}

}