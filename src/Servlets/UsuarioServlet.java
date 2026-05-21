package Servlets;

import java.io.IOException;
import java.sql.SQLException;

import DAO.UsuariosDAO;
import Model.Cliente;
import Model.Empleado;
import Model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/iniciarSesion")
public class UsuarioServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

		String email = request.getParameter("email");
		String contrasena = request.getParameter("password");

		UsuariosDAO ud = new UsuariosDAO();
		try {

			Usuario u = ud.login(email, contrasena);

			if (u != null) { // Primero verificamos si encontró a alguien
				HttpSession inicioSesion = request.getSession();
				inicioSesion.setAttribute("usuario", u);
				if (u instanceof Empleado) {
					response.sendRedirect("paginaAdmin.jsp");
					// Es un trabajador
				} else if (u instanceof Cliente) {
					response.sendRedirect("paginaPrincipal.jsp");
					// Es un cliente
				}
			} else {
				response.sendRedirect("login.jsp?error=1");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}