package Servlets;

import java.io.IOException;
import java.util.ArrayList;

import Model.DetalleVenta;
import Model.Pez;
import Model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AgregarCarrito")
public class VentaServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Usuario u = (Usuario) session.getAttribute("usuario");

        if (u == null) {
            response.sendRedirect("IniciarSesion.jsp?msj=inicia_sesion");
            return;
        }

        // 1. Recoger datos básicos
        int idItem = Integer.parseInt(request.getParameter("id"));
        double precio = Double.parseDouble(request.getParameter("precio"));
        // Nueva bandera para saber qué estamos agregando
        String tipo = request.getParameter("tipo"); // Debes añadir <input type="hidden" name="tipo" value="producto"> en el JSP

        ArrayList<DetalleVenta> carrito = (ArrayList<DetalleVenta>) session.getAttribute("compra");
        if (carrito == null) {
            carrito = new ArrayList<>();
            session.setAttribute("compra", carrito);
        }

        boolean encontrado = false;
        for (DetalleVenta item : carrito) {
            // Lógica inteligente de búsqueda
            boolean mismoPez = (item.getPez() != null && item.getPez().getId() == idItem && !"producto".equals(tipo));
            boolean mismoProd = (item.getProducto() != null && item.getProducto().getId() == idItem && "producto".equals(tipo));

            if (mismoPez || mismoProd) {
                item.setCantidad(item.getCantidad() + 1);
                encontrado = true;
                break;
            }
        }

        if (!encontrado) {
            DetalleVenta dv = new DetalleVenta();
            dv.setPrecioUnitario(precio);
            dv.setCantidad(1);
            
            if ("producto".equals(tipo)) {
                Model.Producto prod = new Model.Producto();
                prod.setId(idItem);
                dv.setProducto(prod); // Asegúrate de que DetalleVenta tenga atributo Producto
            } else {
                Pez p = new Pez();
                p.setId(idItem);
                dv.setPez(p);
            }
            carrito.add(dv);
        }

        // 2. Redirección Inteligente (Vuelve a donde estaba el usuario)
        String referer = request.getHeader("Referer");
        if (referer != null && referer.contains("CatalogoProducto")) {
            response.sendRedirect("CatalogoProducto?agregado=ok");
        } else {
            response.sendRedirect("Catalogo?agregado=ok");
        }
    }
}