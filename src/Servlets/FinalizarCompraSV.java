package Servlets;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import DAO.VentasDAO;
import Model.Cliente;
import Model.DetalleVenta;
import Model.Usuario;
import Model.Venta;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/FinalizarCompra")
public class FinalizarCompraSV extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Usuario u = (Usuario) session.getAttribute("usuario");

        if (u == null) {
            response.sendRedirect("IniciarSesion.jsp");
            return;
        }

        ArrayList<DetalleVenta> carrito = (ArrayList<DetalleVenta>) session.getAttribute("compra");
        if (carrito == null || carrito.isEmpty()) {
            response.sendRedirect("index.jsp?msj=carrito_vacio_o_procesado");
            return; // Detiene la ejecución para no cobrar dos veces
        }

        String direccion = request.getParameter("direccionEnvio");
        String ciudad = request.getParameter("ciudadEnvio");

        double totalPeces = 0;
        for (DetalleVenta item : carrito) {
            totalPeces += item.getPrecioUnitario() * item.getCantidad();
        }
        double costoEnvio = 5000;
        double granTotal = totalPeces + costoEnvio;

        Venta venta = new Venta();
        venta.setUsuario(u);
        venta.setDireccionEnvio(direccion);
        venta.setCiudadEnvio(ciudad);
        venta.setTotalPeces(totalPeces);
        venta.setCostoEnvio(costoEnvio);
        venta.setGranTotal(granTotal);

        try {
            VentasDAO vd = new VentasDAO();
            boolean exito = vd.finalizarCompra(venta, carrito);
            if (exito) {
                session.removeAttribute("compra");
                response.sendRedirect("index.jsp?msj=compra_exitosa");
            } else {
                response.sendRedirect("Carrito.jsp?error=1");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("Carrito.jsp?error=1");
        }
    }
}