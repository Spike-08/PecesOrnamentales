package Servlets;

import java.io.IOException;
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

    // Cambiamos a doGet porque solo queremos "consultar"
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        PecesDAO pd = new PecesDAO();
        
        try {
        ArrayList<Pez> listaPeces = pd.mostrarPeces();
            // 1. Crea una lista de peces llamando al método del DAO
            // List<Pez> lista = ...
            request.setAttribute("misPeces", listaPeces);
            // 2. Guarda esa lista en el request con un nombre (ej: "misPeces")
            // request.setAttribute(..., ...);
            request.getRequestDispatcher("tienda.jsp").forward(request, response);
            // 3. Usa el Dispatcher para ir a "tienda.jsp"
            // Pista: request.getRequestDispatcher("tienda.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

