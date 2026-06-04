package Servlets;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

import DAO.PecesDAO;
import Model.Pez;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Catalogo")
public class PezServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    try {
	        PecesDAO pd = new PecesDAO();
	        String busqueda = request.getParameter("busqueda");
	        if (busqueda == null) busqueda = "";

	        int pagina = 1;
	        if (request.getParameter("pagina") != null) {
	            pagina = Integer.parseInt(request.getParameter("pagina"));
	        }

	        int offset = (pagina - 1) * 6;
	        int totalPeces = pd.contarPeces(busqueda);
	        int totalPaginas = (int) Math.ceil((double) totalPeces / 6);

	        ArrayList<Pez> listaPeces = pd.mostrarPecesPaginados(busqueda, offset);

	        request.setAttribute("misPeces", listaPeces);
	        request.setAttribute("paginaActual", pagina);
	        request.setAttribute("totalPaginas", totalPaginas);
	        request.setAttribute("busqueda", busqueda);
	        System.out.println("Busqueda: '" + busqueda + "' Pagina: " + pagina);
	        System.out.println("Total peces encontrados: " + totalPeces);

	        request.getRequestDispatcher("CatalogoPeces.jsp").forward(request, response);
	    } catch (SQLException e) {
	        e.printStackTrace();
	        request.setAttribute("paginaActual", 1);
	        request.setAttribute("totalPaginas", 0);
	        request.setAttribute("busqueda", "");
	        request.setAttribute("misPeces", new ArrayList<>());
	        request.getRequestDispatcher("CatalogoPeces.jsp").forward(request, response);
	    }
	}
}
