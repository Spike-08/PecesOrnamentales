package Servlets;

import java.io.IOException;
import java.util.ArrayList;

import Model.DetalleVenta;
import Model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AgregarCarrito")
public class VentaServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();
		Usuario u = (Usuario) session.getAttribute("usuario");
		// 1. Intentamos obtener al usuario de la sesión
		// Usuario u = (Usuario) session.getAttribute("usuario");

		if (u == null) {
			// 2. Si no hay nadie, lo mandamos al login
			response.sendRedirect("login.jsp?msj=inicia_sesion");
		} else {
			ArrayList<DetalleVenta> carrito = (ArrayList<DetalleVenta>) session.getAttribute("compra");
			if (carrito == null) {
				carrito = new ArrayList<>();
				// Lo guardamos en la sesión para que "exista" de ahora en adelante
				session.setAttribute("compra", carrito);
			}
			
		}
	}
}
