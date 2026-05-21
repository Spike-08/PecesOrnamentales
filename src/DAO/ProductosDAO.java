package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import DB.ConectorBD;
import Model.Producto;

public class ProductosDAO {

	public ArrayList<Producto> listarProducto() throws SQLException {
		String sql = "SELECT * FROM Productos";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);

		ResultSet rs = ps.executeQuery();

		ArrayList<Producto> productos = new ArrayList<>();

		while (rs.next()) {
			Producto p = new Producto();
			p.setId(rs.getInt("id"));
			p.setNombre(rs.getString("nombre"));
			p.setStock(rs.getInt("stock"));
			p.setPrecio(rs.getDouble("precio"));
			productos.add(p);

		}
		rs.close();
		ps.close();
		return productos;

	}

	public boolean insertarProductos(Producto p) throws SQLException {
		String sql = "INSERT INTO Productos(nombre,stock,precio) VALUES (?,?,?)";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);

		ps.setString(1, p.getNombre());
		ps.setInt(2, p.getStock());
		ps.setDouble(3, p.getPrecio());

		int filas = ps.executeUpdate();
		ps.close();
		return filas > 0;
	}

	public boolean actualizarProductos(Producto p) throws SQLException {
		String sql = "UPDATE Productos SET nombre = ?, stock = ', precio = ? WHERE id = ?";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);

		ps.setString(1, p.getNombre());
		ps.setInt(2, p.getStock());
		ps.setDouble(3, p.getPrecio());
		ps.setInt(4, p.getId());

		int filas = ps.executeUpdate();
		
		ps.close();
		return filas > 0;
	}

	public boolean eliminarProducto(int id) throws SQLException {
		String sql = "DELETE FROM Productos WHERE id = ?";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);

		ps.setInt(1, id);

		int filas = ps.executeUpdate();
		ps.close();
		return filas > 0;
	}

}
