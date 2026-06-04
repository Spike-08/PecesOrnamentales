package Model;

import java.util.Date;

public class Pez {
	private int id;
	private Especie especie = new Especie();
	private String nombreComun;
	private double precio;
	private int stock;
	private String imagen;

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
	

	public Pez(Especie especie, String nombreComun, double precio, int stock, String imagen) {
		super();
		this.especie = especie;
		this.nombreComun = nombreComun;
		this.precio = precio;
		this.stock = stock;
		this.imagen = imagen;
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

	public String getImagen() {
		return imagen;
	}

	public void setImagen(String imagen) {
		this.imagen = imagen;
	}
}