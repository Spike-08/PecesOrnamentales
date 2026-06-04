<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="Model.Usuario"%>
<%
Usuario u = (Usuario) session.getAttribute("usuario");
%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registrarse</title>
<link rel="icon" type="image/png" href="logo.png">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="assets/css/style.css">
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
	<main class="container mt-4 py-5">
		<%
		String res = request.getParameter("res");
		if ("duplicado".equals(res)) {
		%>
		<div class="alert alert-warning">Ese correo electrónico ya está
			registrado.</div>
		<%
		} else if ("error".equals(res) || "error_bd".equals(res)) {
		%>
		<div class="alert alert-danger">No se pudo crear la cuenta.
			Inténtalo de nuevo.</div>
		<%
		}
		%>
		<div class="row justify-content-center">
			<div class="col-12 col-md-8 col-lg-6">
				<h2 class="text-center mb-4">Registro De Usuarios</h2>

				<form action="${pageContext.request.contextPath}/RegistroUsuario"
					method="post">
					<!-- Nombre -->
					<div class="mb-3">
						<label for="inputNombre" class="form-label">Nombre:</label> <input
							type="text" id="inputNombre" name="nombre" class="form-control"
							placeholder="Tu Nombre" required>
					</div>

					<!-- Apellido -->
					<div class="mb-3">
						<label for="apellido" class="form-label">Apellido:</label> <input
							type="text" id="apellido" name="apellido" class="form-control"
							placeholder="Tu Apellido">
					</div>

					<!-- Dirección -->
					<div class="mb-3">
						<label for="direccion" class="form-label">Dirección:</label> <input
							type="text" id="direccion" name="direccion" class="form-control"
							placeholder="Calle: 9 # 9-29" required>
					</div>

					<!-- Teléfono -->
					<div class="mb-3">
						<label for="inputTel" class="form-label">Teléfono:</label> <input
							type="tel" id="inputTel" name="telefono" class="form-control"
							placeholder="612 345 678">
					</div>

					<!-- Email -->
					<div class="mb-3">
						<label for="inputEmail" class="form-label">Email:</label> <input
							type="email" id="inputEmail" name="email" class="form-control"
							placeholder="ejemplo@email.com" required>
					</div>

					<!-- Password -->
					<div class="mb-3">
						<label for="inputPassword6" class="form-label">Contraseña:</label>
						<input type="password" id="inputPassword6" name="password"
							class="form-control" minlength="8" maxlength="20" required>
						<div class="form-text">8-50 caracteres.</div>
					</div>

					<!-- Botón -->
					<div class="d-grid gap-2 mb-4">
						<button type="submit" class="btn btn-primary">Registrarse</button>
					</div>
				</form>

				<p class="text-center">
					¿Ya tienes cuenta? Inicia sesión <a href="iniciarSesion.html">aquí</a>
				</p>
			</div>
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
		crossorigin="anonymous">
		
	</script>
	<script src="assets/js/script.js"></script>
</body>

</html>