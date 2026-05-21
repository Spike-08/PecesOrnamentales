package Model;

public class Empleado extends Usuario{

	private String cargo;
	private String rol;
	 public Empleado(String rol) {
	       this.rol = "ADMIN";
	    }


	public Empleado(int id, String nombre, String apellido, String email, String password, String rol, String cargo) {
		super(id, nombre, apellido, email, password, rol);
		this.cargo = cargo;
	}

	public Empleado() {
		// TODO Auto-generated constructor stub
	}


	public String getCargo() {
		return cargo;
	}

	public void setCargo(String cargo) {
		this.cargo = cargo;
	}
	
	   
	

}
