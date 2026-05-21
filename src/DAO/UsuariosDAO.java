package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import DB.ConectorBD;
import Model.Cliente;
import Model.Empleado;
import Model.Usuario;

public class UsuariosDAO {
	public Usuario login(String email, String pass) throws SQLException {
	    Connection con = ConectorBD.getConexion();
	    // Usamos un LEFT JOIN para traer los datos extra sea cual sea el rol
	    String sql = "SELECT u.*, c.direccion_predeterminada, c.telefono, e.cargo " +
	                 "FROM Usuario u " +
	                 "LEFT JOIN Cliente c ON u.id = c.id_usuario " +
	                 "LEFT JOIN Empleado e ON u.id = e.id_usuario " +
	                 "WHERE u.email = ? AND u.contrasena = ?";
	    
	  
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setString(1, email);
	        ps.setString(2, pass);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            String rol = rs.getString("rol");
	            if (rol.equalsIgnoreCase("ADMIN")) {
	                Empleado emp = new Empleado();
	                // Llenamos datos comunes de Usuario
	                emp.setId(rs.getInt("id"));
	                emp.setNombre(rs.getString("nombre"));
	                emp.setApellido(rs.getString("apellido"));
	                emp.setEmail(rs.getString("email"));
	                // Llenamos dato específico de Admin
	                emp.setCargo(rs.getString("cargo"));
	                return emp;
	            } else {
	                Cliente cli = new Cliente();
	                // Llenamos datos comunes de Usuario
	                cli.setId(rs.getInt("id"));
	                cli.setNombre(rs.getString("nombre"));
	                cli.setApellido(rs.getString("apellido"));
	                cli.setEmail(rs.getString("email"));
	                // Llenamos datos específicos de Cliente
	                cli.setDireccion(rs.getString("direccion_predeterminada"));
	                cli.setTelefono(rs.getString("telefono"));
	                return cli;
	            }
	        }
	   
	    return null; // Login fallido
	}
}
