package Model;

public class DetalleVenta {
	private int id;
	private int idVenta;
	private Pez pez; // Asociamos el objeto Pez completo
	private int cantidad;
	private double precioUnitario; // El precio en el momento de la compra
	private Producto producto;

	public DetalleVenta() {
		super();
	}

	public DetalleVenta(int id, int idVenta, Pez pez, int cantidad, double precioUnitario) {
		super();
		this.id = id;
		this.idVenta = idVenta;
		this.pez = pez;
		this.cantidad = cantidad;
		this.precioUnitario = precioUnitario;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getIdVenta() {
		return idVenta;
	}

	public void setIdVenta(int idVenta) {
		this.idVenta = idVenta;
	}

	public Pez getPez() {
		return pez;
	}

	public void setPez(Pez pez) {
		this.pez = pez;
	}

	public int getCantidad() {
		return cantidad;
	}

	public void setCantidad(int cantidad) {
		this.cantidad = cantidad;
	}

	public double getPrecioUnitario() {
		return precioUnitario;
	}

	public void setPrecioUnitario(double precioUnitario) {
		this.precioUnitario = precioUnitario;
	}

	public Producto getProducto() {
		return producto;
	}

	public void setProducto(Producto producto) {
		this.producto = producto;
	}

}