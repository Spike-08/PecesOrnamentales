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
	
	public boolean finalizarCompra(Venta venta, ArrayList<DetalleVenta> carrito) throws SQLException {
	    Connection con = ConectorBD.getConexion();
	    con.setAutoCommit(false);
	    
	    String sqlVenta = "INSERT INTO Venta (id_usuario, gran_total, total_peces, costo_envio, direccion_envio, ciudad_envio) VALUES (?, ?, ?, ?, ?, ?)";
	    PreparedStatement ps = con.prepareStatement(sqlVenta, PreparedStatement.RETURN_GENERATED_KEYS);
	    ps.setInt(1, venta.getUsuario().getId());
	    ps.setDouble(2, venta.getGranTotal());
	    ps.setDouble(3, venta.getTotalPeces());
	    ps.setDouble(4, venta.getCostoEnvio());
	    ps.setString(5, venta.getDireccionEnvio());
	    ps.setString(6, venta.getCiudadEnvio());
	    ps.executeUpdate();
	    
	    ResultSet rs = ps.getGeneratedKeys();
	    int idNuevaVenta = 0;
	    if (rs.next()) {
	        idNuevaVenta = rs.getInt(1);
	    }

	    String sqlDetalle = "INSERT INTO Detalle_Venta (id_venta, id_pez, id_producto, cantidad, precio_unitario) VALUES (?, ?, ?, ?, ?)";
	    String sqlStockPez = "UPDATE Pez SET stock = stock - ? WHERE id = ?";
	    String sqlStockProd = "UPDATE Productos SET stock = stock - ? WHERE id = ?";

	   PreparedStatement psDetalle = con.prepareStatement(sqlDetalle);
	         PreparedStatement psStockPez = con.prepareStatement(sqlStockPez);
	         PreparedStatement psStockProd = con.prepareStatement(sqlStockProd);

	        for (DetalleVenta item : carrito) {
	            psDetalle.setInt(1, idNuevaVenta);
	            
	            // LÓGICA HÍBRIDA: ¿Es Pez o es Producto?
	            if (item.getPez() != null && item.getPez().getId() > 0) {
	                // Es un PEZ
	                psDetalle.setInt(2, item.getPez().getId());
	                psDetalle.setNull(3, java.sql.Types.INTEGER); // id_producto es NULL
	                
	                // Batch de stock para peces
	                psStockPez.setInt(1, item.getCantidad());
	                psStockPez.setInt(2, item.getPez().getId());
	                psStockPez.addBatch();
	            } else {
	                // Es un PRODUCTO
	                psDetalle.setNull(2, java.sql.Types.INTEGER); // id_pez es NULL
	                psDetalle.setInt(3, item.getProducto().getId());
	                
	                // Batch de stock para productos
	                psStockProd.setInt(1, item.getCantidad());
	                psStockProd.setInt(2, item.getProducto().getId());
	                psStockProd.addBatch();
	            }

	            psDetalle.setInt(4, item.getCantidad());
	            psDetalle.setDouble(5, item.getPrecioUnitario());
	            psDetalle.addBatch();
	        }

	        // Ejecutamos todos los batches
	        psDetalle.executeBatch();
	        psStockPez.executeBatch();
	        psStockProd.executeBatch();
	        
	        
	        ps.close();
	        psDetalle.close();
	        psStockPez.close();
	        psStockProd.close();
	        
	        con.commit();
	        return true;
	}
}
