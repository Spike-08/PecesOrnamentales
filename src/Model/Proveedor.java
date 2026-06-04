package Model;

public class Proveedor {
	private int id;
	private String nombre;
	private String contacto;

	public Proveedor() {
		super();
	}

	public Proveedor(int id, String nombre, String contacto) {
		super();
		this.id = id;
		this.nombre = nombre;
		this.contacto = contacto;
	}
	

	public Proveedor(String nombre, String contacto) {
		super();
		this.nombre = nombre;
		this.contacto = contacto;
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

	public String getContacto() {
		return contacto;
	}

	public void setContacto(String contacto) {
		this.contacto = contacto;
	}

	
}
