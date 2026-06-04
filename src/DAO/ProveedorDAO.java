package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import DB.ConectorBD;
import Model.Proveedor;

public class ProveedorDAO {

	public ArrayList<Proveedor> Listarproveedores() throws SQLException {
		String sql = "SELECT id,nombre FROM Proveedor";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);
		ResultSet rs = ps.executeQuery();
		ArrayList<Proveedor> prov = new ArrayList<>();
		while (rs.next()) {
			Proveedor p = new Proveedor();
			p.setId(rs.getInt("id"));
			p.setNombre(rs.getString("nombre"));
			prov.add(p);
		}
		return prov;

	}

	public boolean insertarProveedor(Proveedor p) throws SQLException {
		String sql = "INSERT INTO Proveedor (nombre,contacto) VALUES (?,?)";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);

		ps.setString(1, p.getNombre());
		ps.setString(2, p.getContacto());

		int filas = ps.executeUpdate();

		return filas > 0;
	}

	public boolean actualizarProveedor(Proveedor p) throws SQLException {

		String sql = "UPDATE Proveedor SET nombre = ?,contacto = ? WHERE id = ?";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);

		ps.setString(1, p.getNombre());
		ps.setString(2, p.getContacto());
		ps.setInt(3, p.getId());

		int filas = ps.executeUpdate();
		return filas > 0;
	}

	public boolean borrarProveedor(int id) throws SQLException {
	    String sql = "DELETE FROM Proveedor WHERE id = ?";
	    PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);
	    ps.setInt(1, id);
	    int filas = ps.executeUpdate();
	    return filas > 0;
	}
}
