package Servlets;

import java.io.IOException;

import DAO.ClientesDAO;
import Model.Cliente;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class ClienteServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        ClientesDAO cd = new ClientesDAO();
        HttpSession session = request.getSession();
        Cliente cliLogueado = (Cliente) session.getAttribute("usuarioLogueado");

        try {
            if ("actualizar".equals(accion)) {
                // Seteamos los nuevos datos al objeto de la sesión
                cliLogueado.setNombre(request.getParameter("txtNombre"));
                cliLogueado.setDireccion(request.getParameter("txtDireccion"));
                cliLogueado.setTelefono(request.getParameter("txtTelefono"));
                
                if (cd.actualizarCliente(cliLogueado)) {
                    response.sendRedirect("perfil.jsp?msj=actualizado");
                }
                
            } else if ("eliminar".equals(accion)) {
                if (cd.eliminarMiCuenta(cliLogueado.getId())) {
                    session.invalidate(); // Matamos la sesión porque el usuario ya no existe
                    response.sendRedirect("index.jsp?msj=cuenta_borrada");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}

