<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="Model.Cliente, Model.Usuario"%>
<%
Usuario u = (Usuario) session.getAttribute("usuario");
if (u == null) {
	response.sendRedirect("IniciarSesion.jsp");
	return;
}
Cliente cli = (u instanceof Cliente) ? (Cliente) u : null;
u = (Usuario) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Perfil Personal</title>
<link rel="icon" type="image/png" href="assets/img/logo.png">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<link rel="stylesheet" href="assets/css/style.css">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
</head>
<body>
	<header class="custom-header">
    <nav class="navbar navbar-expand-md">
        <div class="container">
            <a class="brand-text" href="index.jsp">
                <img src="assets/img/logo.png" alt="" class="logoButton"> EXOPEZ
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-center">
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="index.jsp">Inicio</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="Catalogo">Comprar Pez</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="CatalogoProducto">Productos</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="Informacion.jsp">Cuidados</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="Carrito.jsp"><i class="bi bi-cart"></i> Carrito</a></li>
                    <% if (u == null) { %>
                        <li class="nav-item"><a class="nav-link custom-nav-link" href="RegistroUsuario.jsp">Registrarse</a></li>
                        <li class="nav-item"><button onclick="window.location.href='IniciarSesion.jsp'" class="btn-custom ms-2">Iniciar Sesión</button></li>
                    <% } else { %>
                        <li class="nav-item"><a href="CerrarSesion" class="btn-custom ms-2">Cerrar Sesión</a></li>
                    <% } %>
                    <li class="nav-item">
                        <div class="user-icon-wrapper" onclick="window.location.href='Perfil.jsp'">
                            <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" fill="currentColor" class="bi bi-person-circle" viewBox="0 0 16 16">
                                <path d="M11 6a3 3 0 1 1-6 0 3 3 0 0 1 6 0"/>
                                <path fill-rule="evenodd" d="M0 8a8 8 0 1 1 16 0A8 8 0 0 1 0 8m8-7a7 7 0 0 0-5.468 11.37C3.242 11.226 4.805 10 8 10s4.757 1.225 5.468 2.37A7 7 0 0 0 8 1"/>
                            </svg>
                        </div>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</header>
	<main class="container mt-5 mb-5 py-5">
		<div class="row justify-content-center">
			<div class="col-12 col-lg-10">
				<div class="perfil-card">
					<div class="perfil-cabecera mb-5">
						<div class="perfil-avatar">
							<svg xmlns="http://www.w3.org/2000/svg" width="150" height="150"
								fill="currentColor" viewBox="0 0 16 16">
                            <path d="M11 6a3 3 0 1 1-6 0 3 3 0 0 1 6 0" />
                            <path fill-rule="evenodd"
									d="M0 8a8 8 0 1 1 16 0A8 8 0 0 1 0 8m8-7a7 7 0 0 0-5.468 11.37C3.242 11.226 4.805 10 8 10s4.757 1.225 5.468 2.37A7 7 0 0 0 8 1" />
                        </svg>
						</div>
						<h2 class="perfil-nombre"><%=u.getNombre()%>
							<%=u.getApellido()%></h2>
					</div>

					<div class="iformacion p-4">
						<form action="ClienteServlet" method="POST">
							<input type="hidden" name="accion" value="actualizar">

							<div class="info-item m-3 mb-4">
								<label class="info-label"><i
									class="bi bi-person-vcard-fill"></i> Nombre</label> <input type="text"
									name="txtNombre" class="form-control"
									value="<%=u.getNombre()%>">
							</div>

							<div class="info-item m-3 mb-4">
								<label class="info-label"><i
									class="bi bi-person-vcard-fill"></i> Apellido</label> <input
									type="text" name="txtApellido" class="form-control"
									value="<%=u.getApellido()%>">
							</div>

							<%
							if (cli != null) {
							%>
							<div class="info-item m-3 mb-4">
								<label class="info-label"><i class="bi bi-geo-alt-fill"></i>
									Dirección</label> <input type="text" name="txtDireccion"
									class="form-control"
									value="<%=cli.getDireccion() != null ? cli.getDireccion() : ""%>">
							</div>

							<div class="info-item m-3 mb-4">
								<label class="info-label"><i
									class="bi bi-telephone-fill"></i> Teléfono</label> <input type="tel"
									name="txtTelefono" class="form-control"
									value="<%=cli.getTelefono() != null ? cli.getTelefono() : ""%>">
							</div>
							<%
							}
							%>

							<div class="info-item m-3 mb-4">
								<label class="info-label"><i class="bi bi-envelope-fill"></i>
									Email</label> <input type="email" name="txtEmail" class="form-control"
									value="<%=u.getEmail()%>">
							</div>

							<div class="m-3">
								<button type="submit" class="btn btn-primary">Guardar
									cambios</button>
							</div>
						</form>

						<form action="ClienteServlet" method="POST"
							onsubmit="return confirm('¿Seguro que quieres eliminar tu cuenta?')">
							<input type="hidden" name="accion" value="eliminar">
							<div class="m-3">
								<button type="submit" class="btn btn-danger">Eliminar
									Cuenta</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</main>

	<footer class="footer-simple">
		<div class="footer-content">
			<div class="footer-col">
				<h4>ExoPez</h4>
				<p>Creando experiencias digitales únicas desde 2024.</p>
			</div>
			<div class="footer-col">
				<h4>Enlaces</h4>
				<a href="index.jsp">Inicio</a> <a href="RegistroUsuario.jsp">Registro</a>
				<a href="IniciarSesion.jsp">Inicio Sesión</a>
			</div>
			<div class="footer-col">
				<h4>Contacto</h4>
				<p class="bi bi-envelope-fill">ikebb@plaiaundi.net</p>
			</div>
		</div>
		<div class="footer-copyright">
			<p>© 2024 ExoPez. Todos los derechos reservados.</p>
		</div>
	</footer>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
</body>
</html>