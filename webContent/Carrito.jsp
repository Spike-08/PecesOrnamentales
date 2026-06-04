<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="Model.DetalleVenta, Model.Usuario, java.util.ArrayList"%>
<%
Usuario u = (Usuario) session.getAttribute("usuario");
if (u == null) {
	response.sendRedirect("IniciarSesion.jsp");
	return;
}
ArrayList<DetalleVenta> carrito = (ArrayList<DetalleVenta>) session.getAttribute("compra");
if (carrito == null)
	carrito = new ArrayList<>();

double total = 0;
for (DetalleVenta item : carrito) {
	total += item.getPrecioUnitario() * item.getCantidad();
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Mi Carrito</title>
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
				<a class="brand-text" href="index.jsp"> <img
					src="assets/img/logo.png" alt="" class="logoButton"> EXOPEZ
				</a>
				<button class="navbar-toggler" type="button"
					data-bs-toggle="collapse" data-bs-target="#navbarNav">
					<span class="navbar-toggler-icon"></span>
				</button>
				<div class="collapse navbar-collapse" id="navbarNav">
					<ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-center">
						<li class="nav-item"><a class="nav-link custom-nav-link"
							href="index.jsp">Inicio</a></li>
						<li class="nav-item"><a class="nav-link custom-nav-link"
							href="Catalogo">Comprar Pez</a></li>
						<li class="nav-item"><a class="nav-link custom-nav-link"
							href="CatalogoProducto">Productos</a></li>
						<li class="nav-item"><a class="nav-link custom-nav-link"
							href="Informacion.jsp">Cuidados</a></li>
						<li class="nav-item"><a class="nav-link custom-nav-link"
							href="Carrito.jsp"><i class="bi bi-cart"></i> Carrito</a></li>
						<%
						if (u == null) {
						%>
						<li class="nav-item"><a class="nav-link custom-nav-link"
							href="RegistroUsuario.jsp">Registrarse</a></li>
						<li class="nav-item"><button
								onclick="window.location.href='IniciarSesion.jsp'"
								class="btn-custom ms-2">Iniciar Sesión</button></li>
						<%
						} else {
						%>
						<li class="nav-item"><a href="CerrarSesion"
							class="btn-custom ms-2">Cerrar Sesión</a></li>
						<%
						}
						%>
						<li class="nav-item">
							<div class="user-icon-wrapper"
								onclick="window.location.href='Perfil.jsp'">
								<svg xmlns="http://www.w3.org/2000/svg" width="32" height="32"
									fill="currentColor" class="bi bi-person-circle"
									viewBox="0 0 16 16">
                                <path
										d="M11 6a3 3 0 1 1-6 0 3 3 0 0 1 6 0" />
                                <path fill-rule="evenodd"
										d="M0 8a8 8 0 1 1 16 0A8 8 0 0 1 0 8m8-7a7 7 0 0 0-5.468 11.37C3.242 11.226 4.805 10 8 10s4.757 1.225 5.468 2.37A7 7 0 0 0 8 1" />
                            </svg>
							</div>
						</li>
					</ul>
				</div>
			</div>
		</nav>
	</header>

	<main class="container my-5">
		<h2 class="mb-4">🛒 Mi Carrito</h2>

		<%
		if (carrito.isEmpty()) {
		%>
		<div class="alert alert-info">
			Tu carrito está vacío. <a href="Catalogo">Ver peces</a> o <a
				href="CatalogoProducto">ver productos</a>
		</div>
		<%
		} else {
		%>

		<div class="table-responsive">
			<table class="table table-hover align-middle">
				<thead class="table-dark">
					<tr>
						<th>Pez</th>
						<th>Precio unitario</th>
						<th>Cantidad</th>
						<th>Subtotal</th>
						<th>Eliminar</th>
					</tr>
				</thead>
				<tbody>
					<%
					for (DetalleVenta item : carrito) {
					%>
					<tr>
						<td>
							<%
							if (item.getPez() != null) {
							%> <%=item.getPez().getNombreComun() != null ? item.getPez().getNombreComun() : "Pez #" + item.getPez().getId()%>
							<%
							} else if (item.getProducto() != null) {
							%> <%=item.getProducto().getNombre() != null ? item.getProducto().getNombre()
		: "Producto #" + item.getProducto().getId()%> <%
 }
 %>
						</td>
						<td>€<%=item.getPrecioUnitario()%></td>
						<td><%=item.getCantidad()%></td>
					<td>€<%=item.getPrecioUnitario() * item.getCantidad()%></td>
						<td><a
							href="EliminarCarrito?id=<%=item.getPez() != null ? item.getPez().getId() : item.getProducto().getId()%>&tipo=<%=item.getPez() != null ? "pez" : "producto"%>"
							class="btn btn-danger">Eliminar</a></td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>

		<div class="d-flex justify-content-end">
			<h4>Total: €<%=total%></h4>
		</div>

		<hr>
		<h4 class="mt-4">Datos de envío</h4>
		<form action="FinalizarCompra" method="POST">
			<div class="mb-3">
				<label class="form-label">Dirección de envío</label> <input
					type="text" name="direccionEnvio" class="form-control" required
					value="<%=u instanceof Model.Cliente
		? ((Model.Cliente) u).getDireccion() != null ? ((Model.Cliente) u).getDireccion() : ""
		: ""%>">
			</div>
			<div class="mb-3">
				<label class="form-label">Ciudad</label> <input type="text"
					name="ciudadEnvio" class="form-control" required>
			</div>
			<button type="submit" class="btn btn-success btn-lg">Confirmar
				compra</button>
			<a href="Catalogo" class="btn btn-outline-secondary btn-lg ms-2">Seguir
				comprando</a>
		</form>

		<%
		}
		%>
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
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
		crossorigin="anonymous"></script>
</body>
</html>