package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import DB.ConectorBD;
import Model.DetalleVenta;
import Model.Venta;

public class VentasDAO {
	
	 public boolean finalizarCompra(Venta venta, ArrayList<DetalleVenta>carrito) throws SQLException {
		 Connection con = ConectorBD.getConexion();
		 String sqlVenta = "INSERT INTO Venta (d_usuario, total, direccion_envio, ciudad_envio) VALUES (?, ?, ?, ?))";
		 PreparedStatement ps = con.prepareStatement(sqlVenta,PreparedStatement.RETURN_GENERATED_KEYS);
		 ps.setInt(1, venta.getUsuario().getId());
		 ps.setDouble(2, venta.getGranTotal());
		 ps.setString(3, venta.getDireccionEnvio());
		 ps.setString(4, venta.getCiudadEnvio());
		 ps.executeUpdate();
		 ResultSet rs = ps.getGeneratedKeys();
		 int idNuevaVenta = 0;
		 if(rs.next()) {
			 idNuevaVenta = rs.getInt(1);
		 }
		 
		 String sqlDetalle = "INSERT INTO Detalle_Venta (id_venta, id_pez, cantidad, precio_unitario) VALUES (?, ?, ?, ?)";
		 String sqlStock = "UPDATE Pez SET stock = stock - ? WHERE id = ?";
		 
		 PreparedStatement psDetalle = ConectorBD.getConexion().prepareStatement(sqlDetalle);
		 PreparedStatement psStock = ConectorBD.getConexion().prepareStatement(sqlStock);
		 
		 DetalleVenta item;
		 
		 for (int i = 0; i < carrito.size(); i++) {
			 item = carrito.get(i);
			 // INSERT A LA TABLA VENTA
		 psDetalle.setInt(1, idNuevaVenta);
		 psDetalle.setInt(2, item.getPez().getId());
		 psDetalle.setInt(3, item.getCantidad());
		 psDetalle.setDouble(4, item.getPrecioUnitario());
		 
		 // UPDATE A LA TABLA PEZ (AFECTANDO EL STOCK)
		 psDetalle.setInt(1, item.getCantidad());
		 psDetalle.setInt(2, item.getPez().getId());
		 }
		 psDetalle.executeBatch();
         psStock.executeBatch();

         con.commit(); // SI TODO SALIÓ BIEN, GUARDAMOS CAMBIOS PERMANENTEMENTE
         return true;
	 }
}
