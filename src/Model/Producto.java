package Model;

public class Producto {
	private int id;
	private String nombre;
	private int stock;
	private double precio;
	private String imagen;

	public Producto() {
		super();
	}

	public Producto(int id, String nombre, int stock, double precio, String imagen) {
		super();
		this.id = id;
		this.nombre = nombre;
		this.stock = stock;
		this.precio = precio;
		this.imagen = imagen;
	}

	public Producto(String nombre, double precio, int stock, String imagen) {
		this.nombre = nombre;
		this.stock = stock;
		this.precio = precio;
		this.imagen = imagen;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public int getStock() {
		return stock;
	}

	public void setStock(int stock) {
		this.stock = stock;
	}

	public double getPrecio() {
		return precio;
	}

	public void setPrecio(double precio) {
		this.precio = precio;
	}

	public String getImagen() {
		return imagen;
	}

	public void setImagen(String imagen) {
		this.imagen = imagen;
	}
}
