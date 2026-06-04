package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import DB.ConectorBD;
import Model.Especie;
import Model.Pez;

public class PecesDAO {

	private Connection conexion;

	public PecesDAO() throws SQLException {
		this.conexion = ConectorBD.getConexion();
	}

	public ArrayList<Pez> mostrarPeces() throws SQLException {
		Connection conexion = ConectorBD.getConexion(); // conexión fresca aquí
		String sql = "SELECT P.id, P.nombre_comun, P.imagen, P.precio, P.stock, E.id AS idEspecie, E.nombre_cientifico, R.ph FROM Pez P JOIN Especie E ON P.id_especie = E.id JOIN Requerimientos R ON E.id = R.id_especie";
		PreparedStatement ps = conexion.prepareStatement(sql);
		ResultSet rs = ps.executeQuery();
		ArrayList<Pez> lista = new ArrayList<>();
		while (rs.next()) {
			Pez p = new Pez();
			p.setId(rs.getInt("id"));
			p.setNombreComun(rs.getString("nombre_comun"));
			p.setPrecio(rs.getDouble("precio"));
			p.setStock(rs.getInt("stock"));
			p.setImagen(rs.getString("imagen"));
			Especie e = new Especie();
			e.setNombreCientifico(rs.getString("nombre_cientifico"));
			e.setPh(rs.getDouble("ph"));
			e.setId(rs.getInt("idEspecie"));
			p.setEspecie(e);
			lista.add(p);
		}
		conexion.close();
		rs.close();
		ps.close();
		return lista;
	}

	public ArrayList<Pez> buscarPezPorNombre(String nombreBusqueda) throws SQLException {
		Connection conexion = ConectorBD.getConexion();
		String sql = "SELECT P.id, P.nombre_comun, E.nombre_cientifico, P.precio,E.temperamento FROM Pez P JOIN Especie E ON P.id_especie = E.id WHERE P.nombre_comun LIKE ?";

		PreparedStatement ps = conexion.prepareStatement(sql);
		ps.setString(1, "%" + nombreBusqueda + "%");
		ResultSet rs = ps.executeQuery();

		ArrayList<Pez> listaPeces = new ArrayList<>();
		while (rs.next()) {
			Pez p = new Pez();
			p.setId(rs.getInt("id"));
			p.setNombreComun(rs.getString("nombre_comun"));
			p.setPrecio(rs.getDouble("precio"));

			Especie e = new Especie();
			e.setNombreCientifico(rs.getString("nombre_cientifico"));
			e.setTemperamento(rs.getString("temperamento"));

			p.setEspecie(e);
			listaPeces.add(p);
		}
		conexion.close();
		rs.close();
		ps.close();
		return listaPeces;

	}

	public ArrayList<Pez> mostrarPecesPaginados(String busqueda, int offset) throws SQLException {
		Connection conexion = ConectorBD.getConexion();
		String sql = "SELECT P.id, P.nombre_comun, P.imagen, P.precio, P.stock, E.nombre_cientifico "
				+ "FROM Pez P JOIN Especie E ON P.id_especie = E.id " + "WHERE P.nombre_comun LIKE ? LIMIT 6 OFFSET ?";
		PreparedStatement ps = conexion.prepareStatement(sql);
		ps.setString(1, "%" + busqueda + "%");
		ps.setInt(2, offset);
		ResultSet rs = ps.executeQuery();
		ArrayList<Pez> lista = new ArrayList<>();
		while (rs.next()) {
			Pez p = new Pez();
			p.setId(rs.getInt("id"));
			p.setNombreComun(rs.getString("nombre_comun"));
			p.setPrecio(rs.getDouble("precio"));
			p.setStock(rs.getInt("stock"));
			p.setImagen(rs.getString("imagen"));
			Especie e = new Especie();
			e.setNombreCientifico(rs.getString("nombre_cientifico"));
			p.setEspecie(e);
			lista.add(p);
		}
		conexion.close();
		rs.close();
		ps.close();
		return lista;
	}

	public int contarPeces(String busqueda) throws SQLException {
		Connection conexion = ConectorBD.getConexion();
		String sql = "SELECT COUNT(*) FROM Pez P WHERE P.nombre_comun LIKE ?";
		PreparedStatement ps = conexion.prepareStatement(sql);
		ps.setString(1, "%" + busqueda + "%");
		ResultSet rs = ps.executeQuery();
		if (rs.next()) {
			return rs.getInt(1);
		}
		conexion.close();
		rs.close();
		ps.close();
		return 0;
	}

	public ArrayList<Pez> buscarPezPorPrecio(double precio) throws SQLException {
		Connection conexion = ConectorBD.getConexion();
		String sql = "SELECT P.id, P.nombre_comun, E.nombre_cientifico, P.precio,E.temperamento FROM Pez P JOIN Especie E ON P.id_especie = E.id WHERE precio = ?";
		PreparedStatement ps = conexion.prepareStatement(sql);

		ps.setDouble(1, precio);

		ResultSet rs = ps.executeQuery();

		ArrayList<Pez> listaPeces = new ArrayList<>();

		while (rs.next()) {
			Pez p = new Pez();

			p.setId(rs.getInt("id"));
			p.setNombreComun(rs.getString("nombre_comun"));
			p.setPrecio(rs.getDouble("precio"));

			Especie e = new Especie();

			e.setNombreCientifico(rs.getString("nombre_cientifico"));
			e.setTemperamento(rs.getString("temperamento"));

			p.setEspecie(e);
			listaPeces.add(p);
		}
		conexion.close();
		rs.close();
		ps.close();
		return listaPeces;

	}

	public boolean insertarPez(Pez pez) throws SQLException {
		Connection con = ConectorBD.getConexion();
		PreparedStatement psEspecie;
		PreparedStatement psPez;
		ResultSet rs;

		con.setAutoCommit(false);

		String sqlEspecie = "INSERT INTO Especie (nombre_cientifico, familia, dieta, temperamento) VALUES (?, ?, ?, ?)";

		psEspecie = con.prepareStatement(sqlEspecie, PreparedStatement.RETURN_GENERATED_KEYS);

		psEspecie.setString(1, pez.getEspecie().getNombreCientifico());
		psEspecie.setString(2, pez.getEspecie().getFamilia());
		psEspecie.setString(3, pez.getEspecie().getDieta());
		psEspecie.setString(4, pez.getEspecie().getTemperamento());

		psEspecie.executeUpdate();

		rs = psEspecie.getGeneratedKeys();
		int idEspecieGenerado = 0;
		if (rs.next()) {
			idEspecieGenerado = rs.getInt(1);
		}

		String sqlPez = "INSERT INTO Pez (nombre_comun, precio, stock, id_especie) VALUES (?, ?, ?, ?)";
		psPez = con.prepareStatement(sqlPez);

		psPez.setString(1, pez.getNombreComun());
		psPez.setDouble(2, pez.getPrecio());
		psPez.setInt(3, pez.getStock());
		psPez.setInt(4, idEspecieGenerado);

		int filasPez = psPez.executeUpdate();
		
		String sqlReq = "INSERT INTO Requerimientos (id_especie, ph, temperatura) VALUES (?, ?, ?)";
		PreparedStatement psReq = con.prepareStatement(sqlReq);
		psReq.setInt(1, idEspecieGenerado);
		psReq.setDouble(2, pez.getEspecie().getPh());
		psReq.setString(3, pez.getEspecie().getTemperatura());
		psReq.executeUpdate();
		psReq.close();

		con.commit();

		rs.close();
		psPez.close();
		psEspecie.close();
		con.close();

		return filasPez > 0;

	}

	public boolean actualizarPez(Pez pez) throws SQLException {
		Connection con = ConectorBD.getConexion();
		PreparedStatement ps;

		String sql = "UPDATE Pez SET nombre_comun = ?, precio = ?, stock = ?, id_especie = ? WHERE id = ?";

		ps = con.prepareStatement(sql);

		ps.setString(1, pez.getNombreComun());
		ps.setDouble(2, pez.getPrecio());
		ps.setInt(3, pez.getStock());

		ps.setInt(4, pez.getEspecie().getId());
		ps.setInt(5, pez.getId());

		int filasPez = ps.executeUpdate();

		
		ps.close();
		con.close();

		return filasPez > 0;

	}

	public boolean eliminarPez(int idPez) throws SQLException {
		String sql = "DELETE FROM Pez WHERE id = ?";
		PreparedStatement ps = ConectorBD.getConexion().prepareStatement(sql);

		ps.setInt(1, idPez);
		int filas = ps.executeUpdate();

		ps.close();

		return filas > 0;
	}
}