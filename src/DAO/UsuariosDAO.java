package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;



import DB.ConectorBD;
import Model.Cliente;
import Model.Empleado;
import Model.Usuario;

public class UsuariosDAO {

	
    public Usuario login(String email, String pass) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = ConectorBD.getConexion();
            String sql = "SELECT u.*, c.direccion_predeterminada, c.telefono, e.cargo " + "FROM Usuario u "
    				+ "LEFT JOIN Cliente c ON u.id = c.id_usuario " + "LEFT JOIN Empleado e ON u.id = e.id_usuario "
    				+ "WHERE u.email = ? AND u.contrasena = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, email);   // AÑADE ESTO
            pstmt.setString(2, pass);    // AÑADE ESTO
            rs = pstmt.executeQuery();

            if (rs.next()) {
				String rol = rs.getString("rol");

				if (rol.equalsIgnoreCase("ADMIN")) {
					Empleado emp = new Empleado();
					emp.setId(rs.getInt("id"));
					emp.setNombre(rs.getString("nombre"));
					emp.setApellido(rs.getString("apellido"));
					emp.setEmail(rs.getString("email"));
					emp.setCargo(rs.getString("cargo"));
					return emp;
				} else {
					Cliente cli = new Cliente();
					cli.setId(rs.getInt("id"));
					cli.setNombre(rs.getString("nombre"));
					cli.setApellido(rs.getString("apellido"));
					cli.setEmail(rs.getString("email"));
					cli.setDireccion(rs.getString("direccion_predeterminada"));
					cli.setTelefono(rs.getString("telefono"));
					return cli;
				}
			}
		

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
		return null;

   
    }
}
