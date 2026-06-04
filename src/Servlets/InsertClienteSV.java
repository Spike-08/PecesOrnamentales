package Servlets;

import java.io.IOException;
import java.sql.SQLException;

import DAO.ClientesDAO;
import Model.Cliente;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegistroUsuario")
public class InsertClienteSV extends HttpServlet {

	public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
	    
	    String nombre = request.getParameter("nombre");
	    String apellido = request.getParameter("apellido");
	    String direccion = request.getParameter("direccion");
	    String telefono = request.getParameter("telefono");
	    String email = request.getParameter("email");
	    String contrasena = request.getParameter("password");
	    
	    Cliente c = new Cliente(nombre, apellido, email, contrasena, "CLIENTE", telefono, direccion);
	    ClientesDAO cd = new ClientesDAO();
	    
	    try {
	        boolean exito = cd.registroClientes(c);
	        
	        if (exito) {
	            // REGISTRO CORRECTO: Redirigimos al Login con mensaje de éxito
	            response.sendRedirect("IniciarSesion.jsp?res=registro_ok");
	            return; // Importante para detener la ejecución
	        } else {
	            // FALLO EN LA INSERCIÓN: Volvemos al registro
	            response.sendRedirect("RegistroUsuario.jsp?res=error");
	            return;
	        }
	        
	    } catch (SQLException e) {
	        e.printStackTrace();
	        // Si el error es por correo duplicado (Código 1062 en MySQL)
	        if (e.getErrorCode() == 1062) {
	            response.sendRedirect("RegistroUsuario.jsp?res=duplicado");
	        } else {
	            response.sendRedirect("RegistroUsuario.jsp?res=error_bd");
	        }
	    }
	}
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
	    // Redirigir al formulario si alguien entra por GET
	    request.getRequestDispatcher("/RegistroUsuario.jsp").forward(request, response);
	}
}
