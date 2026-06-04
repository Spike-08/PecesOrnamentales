package Servlets;
import java.io.IOException;
import DAO.ClientesDAO;
import Model.Cliente;
import Model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ClienteServlet")
public class ClienteServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        ClientesDAO cd = new ClientesDAO();
        HttpSession session = request.getSession();
        Cliente cliLogueado = (Cliente) session.getAttribute("usuario");

        if (cliLogueado == null) {
            response.sendRedirect("IniciarSesion.jsp");
            return;
        }

        try {
            if ("actualizar".equals(accion)) {
                cliLogueado.setNombre(request.getParameter("txtNombre"));
                cliLogueado.setApellido(request.getParameter("txtApellido"));
                cliLogueado.setEmail(request.getParameter("txtEmail"));
                cliLogueado.setDireccion(request.getParameter("txtDireccion"));
                cliLogueado.setTelefono(request.getParameter("txtTelefono"));
                if (cd.actualizarCliente(cliLogueado)) {
                    session.setAttribute("usuario", cliLogueado);
                    response.sendRedirect("Perfil.jsp?msj=actualizado");
                }
            } else if ("eliminar".equals(accion)) {
                if (cd.eliminarMiCuenta(cliLogueado.getId())) {
                    session.invalidate();
                    response.sendRedirect("index.jsp?msj=cuenta_borrada");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp");
        }
    }
}