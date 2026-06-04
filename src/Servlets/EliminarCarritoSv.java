package Servlets;
import java.io.IOException;
import java.util.ArrayList;

import Model.DetalleVenta;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/EliminarCarrito")
public class EliminarCarritoSv extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Obtener la sesión y el carrito
        HttpSession session = request.getSession();
        ArrayList<DetalleVenta> carrito = (ArrayList<DetalleVenta>) session.getAttribute("compra");

        // 2. VALIDACIÓN CRÍTICA: Si el carrito no existe, lo instanciamos (aunque debería existir)
        if (carrito == null) {
            carrito = new ArrayList<>();
            session.setAttribute("compra", carrito);
        }

        try {
            int idEliminar = Integer.parseInt(request.getParameter("id"));
            String tipo = request.getParameter("tipo"); // Acuérdate de pasar esto desde el JSP

            // 3. Borrado seguro
            carrito.removeIf(item -> {
                if ("producto".equals(tipo)) {
                    return item.getProducto() != null && item.getProducto().getId() == idEliminar;
                } else {
                    return item.getPez() != null && item.getPez().getId() == idEliminar;
                }
            });

            // 4. Actualizar la sesión explícitamente (algunos servidores lo requieren)
            session.setAttribute("compra", carrito);

        } catch (NumberFormatException e) {
            System.out.println("Error al eliminar: ID no válido");
        }

        response.sendRedirect("Carrito.jsp");
    }
}