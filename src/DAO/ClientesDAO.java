package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import DB.ConectorBD;
import Model.Cliente;

public class ClientesDAO {

	public boolean registroClientes(Cliente c) throws SQLException {
		Connection con = ConectorBD.getConexion();
		con.setAutoCommit(false);
		
		String sql = "INSERT INTO Usuario (nombre, apellido, email, contrasena, rol) VALUES (?, ?, ?, ?, 'CLIENTE')";
		PreparedStatement psU = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);

		psU.setString(1, c.getNombre());
		psU.setString(2, c.getApellido());
		psU.setString(3, c.getEmail());
		psU.setString(4, c.getContrasena());
		psU.executeUpdate();

		ResultSet rs = psU.getGeneratedKeys();

		int nuevoID = 0;

		if (rs.next()) {
			nuevoID = rs.getInt(1);
		}

		String sqlC = "INSERT INTO Cliente (id_usuario, direccion_predeterminada, telefono) VALUES (?, ?, ?)";
		PreparedStatement psC = con.prepareStatement(sqlC);
		psC.setInt(1, nuevoID);
		psC.setString(2, c.getDireccion());
		psC.setString(3, c.getTelefono());
		psC.executeUpdate();

		con.commit();
		
		psU.close();
		con.close();
		psC.close();
		
		return true;

	}

	public boolean actualizarCliente(Cliente c) throws SQLException {
		Connection con = ConectorBD.getConexion();
		con.setAutoCommit(false);
		
		String sqlU = "UPDATE Usuario SET nombre=?, apellido=?, email=? WHERE id=?";
        PreparedStatement psU = con.prepareStatement(sqlU);
        psU.setString(1, c.getNombre());
        psU.setString(2, c.getApellido());
        psU.setString(3, c.getEmail());
        psU.setInt(4, c.getId()); 
        psU.executeUpdate();
        
        String sqlC = "UPDATE Cliente SET direccion_predeterminada=?, telefono=? WHERE id_usuario=?";
        PreparedStatement psC = con.prepareStatement(sqlC);
        psC.setString(1, c.getDireccion());
        psC.setString(2, c.getTelefono());
        psC.setInt(3, c.getId());
        psC.executeUpdate();

        con.commit();
        return true;
	}

	public boolean eliminarMiCuenta(int idLogueado) throws SQLException {
	   
	    String sql = "DELETE FROM Usuario WHERE id = ?";
	    
	    	Connection con = ConectorBD.getConexion();
	         PreparedStatement ps = con.prepareStatement(sql);
	        
	        ps.setInt(1, idLogueado);
	        int filas = ps.executeUpdate();
	        con.close();
	        ps.close();
	       
	        return filas > 0;
	}
}
