<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="Model.Producto, java.util.ArrayList"%>
<%@ page import="Model.Usuario"%>
<%
Usuario u = (Usuario) session.getAttribute("usuario");
%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Productos para peces</title>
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
	<main>
		<%
		Integer paginaActualObj = (Integer) request.getAttribute("paginaActual");
		Integer totalPaginasObj = (Integer) request.getAttribute("totalPaginas");
		int paginaActual = (paginaActualObj != null) ? paginaActualObj : 1;
		int totalPaginas = (totalPaginasObj != null) ? totalPaginasObj : 0;
		String busqueda = (String) request.getAttribute("busqueda");
		if (busqueda == null)
			busqueda = "";
		%>
		<div class="row justify-content-center mb-4">
			<div class="col-md-6">
				<form action="CatalogoProducto" method="GET" class="input-group">
					<input type="text" name="busqueda" class="form-control"
						placeholder="Buscar producto..." value="<%=busqueda%>">
					<button class="btn btn-danger" type="submit">Buscar</button>
				</form>
			</div>
		</div>
		<div class="row g-4">
			<%
			ArrayList<Producto> listaProductos = (ArrayList<Producto>) request.getAttribute("misProductos");
			if (listaProductos != null && !listaProductos.isEmpty()) {
				for (Producto p : listaProductos) {
			%>
			<div class="col-12 col-md-6 col-lg-4">
				<div class="card h-100 shadow-sm pez-card">
					<h2 class="card-header bg-danger text-white text-center h5"><%=p.getNombre()%></h2>
					<img class="custom-imagen"
						src="<%=request.getContextPath()%>/assets/img/<%=p.getImagen()%>"
						alt="<%=p.getStock()%>" class="card-img-top"
						style="height: 300px; object-fit: cover;">
					<div class="card-body d-flex flex-column">
						<form action="AgregarCarrito" method="POST">
							<input type="hidden" name="id" value="<%=p.getId()%>"> <input
								type="hidden" name="precio" value="<%=p.getPrecio()%>">
							<input type="hidden" name="tipo" value="producto">
							<button type="submit" class="btn btn-dark">Agregar</button>
						</form>
					</div>
					<div class="card-footer bg-dark text-white text-center">
						<p class="mb-0">
							<i>€<%=p.getPrecio()%> 
							</i>
						</p>
					</div>
				</div>
			</div>
			<%
			}
			} else {
			%>
			<p class="text-center">No hay productos disponibles.</p>
			<%
			}
			%>
		</div>
		<div class="d-flex justify-content-center mt-4">
			<nav>
				<ul class="pagination">
					<%
					for (int i = 1; i <= totalPaginas; i++) {
					%>
					<li class="page-item <%=(i == paginaActual) ? "active" : ""%>">
						<a class="page-link"
						href="CatalogoProducto?pagina=<%=i%>&busqueda=<%=busqueda%>">
							<%=i%>
					</a>
					</li>
					<%
					}
					%>
				</ul>
			</nav>
		</div>

	</main>
	<footer class="footer-simple">
    <div class="footer-content">
        <div class="footer-col"><h4>ExoPez</h4><p>Creando experiencias digitales únicas desde 2024.</p></div>
        <div class="footer-col">
            <h4>Enlaces</h4>
            <a href="index.jsp">Inicio</a>
            <a href="RegistroUsuario.jsp">Registro</a>
            <a href="IniciarSesion.jsp">Inicio Sesión</a>
        </div>
        <div class="footer-col"><h4>Contacto</h4><p class="bi bi-envelope-fill"> ikebb@plaiaundi.net</p></div>
    </div>
    <div class="footer-copyright"><p>© 2024 ExoPez. Todos los derechos reservados.</p></div>
</footer>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
	<script src="assets/js/script.js"></script>
</body>

</html>