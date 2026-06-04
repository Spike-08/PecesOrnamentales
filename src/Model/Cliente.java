package Model;

public class Cliente extends Usuario{
	
	private String telefono;
	private String direccion;
	

	public Cliente() {
		super();
	}
	public Cliente(int id, String nombre, String apellido, String email, String password, String rol, String telefono,
			String direccion) {
		super(id, nombre, apellido, email, password, rol);
		this.telefono = telefono;
		this.direccion = direccion;
	}
	
	
	public Cliente(String nombre, String apellido, String email, String contrasena, String rol, String telefono,
			String direccion) {
		super(nombre, apellido, email, contrasena, rol);
		this.telefono = telefono;
		this.direccion = direccion;
	}
	public String getTelefono() {
		return telefono;
	}
	public void setTelefono(String telefono) {
		this.telefono = telefono;
	}
	public String getDireccion() {
		return direccion;
	}
	public void setDireccion(String direccion) {
		this.direccion = direccion;
	}


}