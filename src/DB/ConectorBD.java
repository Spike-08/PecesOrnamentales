package DB;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConectorBD {
	private static Connection conexion;

	public static Connection getConexion() {
	    try {
	        if (conexion == null || conexion.isClosed()) {
	            conectar();
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return conexion;
	}

	public static void setConexion(Connection conexion) {
		ConectorBD.conexion = conexion;
	}

	public static void conectar() {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Driver cargado");
			try {

				conexion = DriverManager.getConnection("jdbc:mysql://localhost:3306/PecesOrnamentales", "root",
						"_Plaiaundi25");
				System.out.println("Conexión establecida");
			} catch (Exception e) {
				System.out.println("Error en la conexión: " + e.getMessage());
			}
		} catch (Exception e) {
			System.out.println("Error al cargar el driver: " + e.getMessage());
		}
	}

	public static void cerrarConexion() throws SQLException {
		if (conexion != null && !conexion.isClosed()) {
			conexion.close();
			System.out.println("Conexión cerrada");
		}
	}
}
