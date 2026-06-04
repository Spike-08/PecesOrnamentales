package Servlets;

import java.io.IOException;
import java.sql.SQLException;

import DAO.PecesDAO;
import DAO.ProductosDAO;
import DAO.ProveedorDAO;
import Model.Especie;
import Model.Pez;
import Model.Producto;
import Model.Proveedor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String accion = request.getParameter("accion");

		if ("insertarPez".equals(accion)) {
			
			String nombreComun = request.getParameter("nombreComun");
			String precio = request.getParameter("precio");
			String stock = request.getParameter("stock");
			String imagen = request.getParameter("imagen");
			String nombreCientifico = request.getParameter("nombreCientifico");
			String familia = request.getParameter("familia");
			String dieta = request.getParameter("dieta");
			String temperamento = request.getParameter("temperamento");
			double ph = Double.parseDouble(request.getParameter("ph"));
			String temperatura = request.getParameter("temperatura");

			double precioR = Double.parseDouble(precio);
			int stockR = Integer.parseInt(stock);

			Especie e = new Especie(nombreCientifico, familia, dieta, temperamento);
			e.setPh(ph);
			e.setTemperatura(temperatura);
			Pez p = new Pez(e, nombreComun, precioR, stockR, imagen);

			try {
				PecesDAO pd = new PecesDAO();
				pd.insertarPez(p);
				System.out.println("pH: " + p.getEspecie().getPh());
				System.out.println("Temperatura: " + p.getEspecie().getTemperatura());
				response.sendRedirect("AdministracionAdmin.jsp");
			} catch (SQLException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			}
			// captura parámetros
			// crea objeto Pez y Especie
			// llama pd.insertarPez(pez)
			// redirige a PanelAdmin.jsp
		} else if ("actualizarPez".equals(accion)) {
			String nombreComun = request.getParameter("nombreComun");
			
			String precio = request.getParameter("precio");
			String stock = request.getParameter("stock");
			String imagen = request.getParameter("imagen");
			String nombreCientifico = request.getParameter("nombreCientifico");
			String familia = request.getParameter("familia");
			String dieta = request.getParameter("dieta");
			String temperamento = request.getParameter("temperamento");
			double ph = Double.parseDouble(request.getParameter("ph"));
			String temperatura = request.getParameter("temperatura");
			double precioR = Double.parseDouble(precio);
			int stockR = Integer.parseInt(stock);
			int idPez = Integer.parseInt(request.getParameter("idPez"));
			int idEspecie = Integer.parseInt(request.getParameter("idEspecie"));

			Especie e = new Especie(nombreCientifico, familia, dieta, temperamento);
			e.setPh(ph);
			e.setTemperatura(temperatura);
			e.setId(idEspecie);
			Pez p = new Pez(e, nombreComun, precioR, stockR, imagen);
			p.setId(idPez);

			try {
				PecesDAO pd = new PecesDAO();
				System.out.println("Actualizando pez id: " + idPez);
				pd.actualizarPez(p);
				System.out.println("Actualizado OK");
				response.sendRedirect("AdministracionAdmin.jsp");
			} catch (SQLException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			}

			// ...
		} else if ("eliminarPez".equals(accion)) {
			
			int id = Integer.parseInt(request.getParameter("id"));
			
			try {
				PecesDAO pd = new PecesDAO();
				pd.eliminarPez(id);
				response.sendRedirect("AdministracionAdmin.jsp?res=ok&accion=eliminar");
			} catch (SQLException e) {
				response.sendRedirect("AdministracionAdmin.jsp?res=error");
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			// ...
		} else if ("insertarProducto".equals(accion)) {
			
			String nombre = request.getParameter("nombre");
			double precio = Double.parseDouble(request.getParameter("precio"));
			int stock = Integer.parseInt(request.getParameter("stock"));
			String imagen = request.getParameter("imagen");

			Producto p = new Producto(nombre, precio, stock, imagen);

			try {
				ProductosDAO pd = new ProductosDAO();
				pd.insertarProductos(p);
				response.sendRedirect("AdministracionAdmin.jsp");
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

		} else if ("actualizarProducto".equals(accion)) {
			
			String nombre = request.getParameter("nombre");
			double precio = Double.parseDouble(request.getParameter("precio"));
			int stock = Integer.parseInt(request.getParameter("stock"));
			String imagen = request.getParameter("imagen");
			int id = Integer.parseInt(request.getParameter("idProducto"));

			Producto p = new Producto(id, nombre, stock, precio, imagen);

			ProductosDAO pd = new ProductosDAO();
			
			try {
				pd.actualizarProductos(p);
				response.sendRedirect("AdministracionAdmin.jsp");
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

		} else if ("eliminarProducto".equals(accion)) {
			
			int id = Integer.parseInt(request.getParameter("id"));
			ProductosDAO pd = new ProductosDAO();
			
			try {
				pd.eliminarProducto(id);
				response.sendRedirect("AdministracionAdmin.jsp");
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		} else if ("insertarProveedor".equals(accion)) {
			
			String nombre = request.getParameter("nombre");
			String contacto = request.getParameter("contacto");
			Proveedor p = new Proveedor(nombre, contacto);

			ProveedorDAO pd = new ProveedorDAO();
			
			try {
				pd.insertarProveedor(p);
				response.sendRedirect("AdministracionAdmin.jsp");
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		} else if ("actualizarProveedor".equals(accion)) {
			
			String nombre = request.getParameter("nombre");
			String contacto = request.getParameter("contacto");
			int id = Integer.parseInt(request.getParameter("idProveedor"));
			
			Proveedor p = new Proveedor(nombre, contacto);
			p.setId(id);
			ProveedorDAO pd = new ProveedorDAO();
			
			try {
				pd.actualizarProveedor(p);
				response.sendRedirect("AdministracionAdmin.jsp");
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

		} else if ("eliminarProveedor".equals(accion)) {
			
			int id = Integer.parseInt(request.getParameter("id"));
			
			ProveedorDAO pd = new ProveedorDAO();
			
			try {
				pd.borrarProveedor(id);
				response.sendRedirect("AdministracionAdmin.jsp");
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		// etc
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// para eliminar que viene por GET
		doPost(request, response);
	}
}