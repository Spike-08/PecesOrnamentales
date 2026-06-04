package Servlets;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

import DAO.ProductosDAO;
import Model.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CatalogoProducto")
public class ProductoServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    try {
	        ProductosDAO pd = new ProductosDAO();
	        String busqueda = request.getParameter("busqueda");
	        if (busqueda == null) busqueda = "";

	        int pagina = 1;
	        if (request.getParameter("pagina") != null) {
	            pagina = Integer.parseInt(request.getParameter("pagina"));
	        }

	        int offset = (pagina - 1) * 6;
	        int totalProductos = pd.contarProductos(busqueda);
	        int totalPaginas = (int) Math.ceil((double) totalProductos / 6);

	        ArrayList<Producto> listaProductos = pd.listarProductosPaginados(busqueda, offset);

	        request.setAttribute("misProductos", listaProductos);
	        request.setAttribute("paginaActual", pagina);
	        request.setAttribute("totalPaginas", totalPaginas);
	        request.setAttribute("busqueda", busqueda);


	        request.getRequestDispatcher("CatalogoProductos.jsp").forward(request, response);
	    } catch (SQLException e) {
	        e.printStackTrace();
	        request.setAttribute("paginaActual", 1);
	        request.setAttribute("totalPaginas", 0);
	        request.setAttribute("busqueda", "");
	        request.setAttribute("miProductos", new ArrayList<>());
	        request.getRequestDispatcher("CatalogoProductos.jsp").forward(request, response);
	    }
	}
}
