package Model;

public class Venta {
	private int id;
	private Usuario usuario;
	private String direccionEnvio;
	private String ciudadEnvio;
	private double costoEnvio;
	private double totalPeces; // Suma de los peces
	private double granTotal; // totalPeces + costoEnvio

	public Venta() {
		super();
	}

	public Venta(int id, Usuario usuario, String direccionEnvio, double costoEnvio, double totalPeces, double granTotal,
			String ciudadEnvio) {
		super();
		this.id = id;
		this.usuario = usuario;
		this.direccionEnvio = direccionEnvio;
		this.costoEnvio = costoEnvio;
		this.totalPeces = totalPeces;
		this.granTotal = granTotal;
		this.ciudadEnvio = ciudadEnvio;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public Usuario getUsuario() {
		return usuario;
	}

	public void setUsuario(Usuario usuario) {
		this.usuario = usuario;
	}

	public String getDireccionEnvio() {
		return direccionEnvio;
	}

	public void setDireccionEnvio(String direccionEnvio) {
		this.direccionEnvio = direccionEnvio;
	}

	public double getCostoEnvio() {
		return costoEnvio;
	}

	public void setCostoEnvio(double costoEnvio) {
		this.costoEnvio = costoEnvio;
	}

	public double getTotalPeces() {
		return totalPeces;
	}

	public void setTotalPeces(double totalPeces) {
		this.totalPeces = totalPeces;
	}

	public double getGranTotal() {
		return granTotal;
	}

	public void setGranTotal(double granTotal) {
		this.granTotal = granTotal;
	}

	public String getCiudadEnvio() {
		return ciudadEnvio;
	}

	public void setCiudadEnvio(String ciudadEnvio) {
		this.ciudadEnvio = ciudadEnvio;
	}

	public void calcularGranTotal() {
		this.granTotal = this.totalPeces + this.costoEnvio;
	}

}
