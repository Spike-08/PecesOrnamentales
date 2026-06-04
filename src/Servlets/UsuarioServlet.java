package Servlets;

import java.io.IOException;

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

@WebServlet("/UsuarioServlet")
public class UsuarioServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{

		String email = request.getParameter("email");
		String contrasena = request.getParameter("password");

		System.out.println("Intentando login con email: " + email); // Para debug

		UsuariosDAO ud = new UsuariosDAO();
		Usuario u = ud.login(email, contrasena);

		if (u != null) {
		    System.out.println("Usuario encontrado, tipo: " + u.getClass().getSimpleName()); // Para debug
		    HttpSession inicioSesion = request.getSession();
		    inicioSesion.setAttribute("usuario", u);

		    if (u instanceof Empleado) {
		        response.sendRedirect("AdministracionAdmin.jsp"); 
		    } else if (u instanceof Cliente) {
		        response.sendRedirect("index.jsp");
		    }
		} else {
		    System.out.println("Usuario no encontrado, redirigiendo a IniciarSesion.jsp?error=1"); // Para debug
		    // CORREGIDO: Usando el nombre exacto de tu archivo
		    response.sendRedirect("IniciarSesion.jsp?error=1");
		}
	}
}