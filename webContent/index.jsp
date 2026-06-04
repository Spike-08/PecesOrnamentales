<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Usuario"%>
<%
Usuario u = (Usuario) session.getAttribute("usuario");
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ExoPez - Tu Acuario Perfecto</title>
<link rel="icon" type="image/png" href="assets/img/logo.png">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
    integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<link rel="stylesheet" href="assets/css/style.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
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
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="Informacion.jsp">Cuidados</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="Catalogo">Comprar Pez</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="CatalogoProducto">Productos</a></li>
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
    String msj = request.getParameter("msj");
    if ("compra_exitosa".equals(msj)) {
    %>
    <div class="alert alert-success alert-dismissible fade show m-3" role="alert">
        ✅ ¡Compra realizada con éxito! Gracias por tu pedido.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% } %>

    <!-- HERO -->
    <section class="hero-section">
        <div class="container text-white text-center">
            <h1 class="hero-title mb-4">🐟 Crea tu propio ecosistema marino hoy mismo 🌊</h1>
            <p class="lead mb-4 fs-3">Todo lo que necesitas para un acuario espectacular</p>
            <button class="btn btn-brillante" onclick="window.location.href='Catalogo'">📖 Ver Catálogo Completo</button>
        </div>
    </section>

    <!-- KITS -->
    <section class="container my-5 py-4">
        <div class="text-center mb-5">
            <span class="badge bg-danger mb-2 fs-6">🔥 OFERTA ESPECIAL</span>
            <h2 class="display-5 fw-bold">Kits de inicio para principiantes</h2>
            <p class="lead text-muted">Todo lo que necesitas en un solo paquete</p>
        </div>
        <div class="row justify-content-center g-4">
            <div class="col-12 col-md-6 col-lg-4">
                <div class="kit-card card h-100">
                    <img class="card-img-top" style="height:220px;object-fit:cover;"
                        src="https://upload.wikimedia.org/wikipedia/commons/thumb/6/60/Shinygoldfish.jpg/1280px-Shinygoldfish.jpg"
                        alt="Goldfish">
                    <div class="card-body d-flex flex-column">
                        <span class="badge bg-warning text-dark mb-2">⭐ MÁS VENDIDO</span>
                        <h3 class="card-title h4">Kit Principiante Goldfish</h3>
                        <ul class="list-unstyled flex-grow-1">
                            <li>✓ Pecera 20L</li>
                            <li>✓ 2 Peces Goldfish</li>
                            <li>✓ Comida premium (100g)</li>
                            <li>✓ Acondicionador de agua</li>
                            <li>✓ Filtro básico</li>
                        </ul>
                        <div class="my-3">
                            <span class="precio-original">€89.99</span>
                            <span class="precio-oferta ms-2">€59.99</span>
                        </div>
                        <a href="Catalogo" class="btn btn-danger">Comprar Kit →</a>
                    </div>
                </div>
            </div>
            <div class="col-12 col-md-6 col-lg-4">
                <div class="kit-card card h-100">
                    <img class="card-img-top" style="height:220px;object-fit:cover;"
                        src="https://cdn.shopify.com/s/files/1/0067/6950/8415/files/betta-fish-care-guide_600x600.jpg?v=1723706672"
                        alt="Betta">
                    <div class="card-body d-flex flex-column">
                        <span class="badge bg-info text-dark mb-2">🐠 PARA EXPERTOS</span>
                        <h3 class="card-title h4">Kit Acuario Tropical</h3>
                        <ul class="list-unstyled flex-grow-1">
                            <li>✓ Pecera 50L</li>
                            <li>✓ 5 Peces tropicales</li>
                            <li>✓ Calentador 50W</li>
                            <li>✓ Filtro externo</li>
                            <li>✓ Decoración incluida</li>
                        </ul>
                        <div class="my-3">
                            <span class="precio-original">€199.99</span>
                            <span class="precio-oferta ms-2">€149.99</span>
                        </div>
                        <a href="Catalogo" class="btn btn-danger">Comprar Kit →</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CATEGORÍAS -->
    <section class="custom-search py-5 my-4">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="display-5 fw-bold">¿Qué estás buscando?</h2>
                <p class="lead text-muted">Elige tu aventura acuática</p>
            </div>
            <div class="row g-4">
                <div class="col-md-6">
                    <div class="categoria-card position-relative">
                        <img src="assets/img/catalogoPez.png" class="img-fluid w-100" alt="Nuestros Peces"
                            style="height:300px;object-fit:cover;">
                        <div class="categoria-overlay">
                            <h3 class="display-6 fw-bold mb-3">🐠 Nuestros Peces</h3>
                            <p class="mb-3">Más de 50 especies tropicales, de agua fría y marinos</p>
                            <button class="btn btn-light btn-lg rounded-pill px-4"
                                onclick="window.location.href='Catalogo'">Ir a Peces →</button>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="categoria-card position-relative">
                        <img src="assets/img/CatalogoProducto.png" class="img-fluid w-100" alt="Equipamiento"
                            style="height:300px;object-fit:cover;">
                        <div class="categoria-overlay">
                            <h3 class="display-6 fw-bold mb-3">⚙️ Equipamiento y Cuidados</h3>
                            <p class="mb-3">Filtros, iluminación, alimentos y accesorios premium</p>
                            <button class="btn btn-light btn-lg rounded-pill px-4"
                                onclick="window.location.href='CatalogoProducto'">Ir a Productos →</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- PECES DEL MES -->
    <section class="container my-5 py-4">
        <div class="text-center mb-5">
            <span class="badge bg-success mb-2 fs-6">✨ NOVEDADES</span>
            <h2 class="display-5 fw-bold">Peces del Mes</h2>
            <p class="lead text-muted">Las especies más solicitadas por nuestros clientes</p>
        </div>
        <div class="row justify-content-center g-4">
            <div class="col-md-5 col-lg-4">
                <div class="pez-card card position-relative h-100">
                    <span class="badge-novedad">🔥 Más popular</span>
                    <img src="https://m.media-amazon.com/images/I/51Qldsec7WL._AC_UF1000,1000_QL80_.jpg"
                        class="pez-img w-100" style="height:220px;object-fit:cover;" alt="Pez Betta">
                    <div class="card-body">
                        <h3 class="card-title h5">Pez Betta Macho</h3>
                        <p class="text-muted small">Betta splendens</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h5 mb-0 text-danger">€12.99</span>
                            <span class="text-muted text-decoration-line-through">€15.99</span>
                            <a href="Catalogo" class="btn btn-sm btn-outline-primary">Ver más</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-5 col-lg-4">
                <div class="pez-card card h-100">
                    <img src="https://preview.redd.it/does-my-fantail-goldfish-look-healthy-v0-ksmibpksr8fc1.jpeg?auto=webp&s=c3c8fd93e0fdba0eba972a982a5f27d8800dbe8c"
                        class="w-100" style="height:220px;object-fit:cover;" alt="Goldfish">
                    <div class="card-body">
                        <h3 class="card-title h5">Goldfish Cola de Velo</h3>
                        <p class="text-muted small">Carassius auratus</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h5 mb-0 text-danger">€8.99</span>
                            <a href="Catalogo" class="btn btn-sm btn-outline-primary">Ver más</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-5 col-lg-4">
                <div class="pez-card card position-relative h-100">
                    <span class="badge-novedad">🌟 Nuevo</span>
                    <img src="https://aquaplantasmx.com/cdn/shop/products/NeonTetra_1_-_copia_1024x1024_d2f0683d-4684-4986-9b80-0420363e3bdb_grande.jpg?v=1500767792"
                        class="w-100" style="height:220px;object-fit:cover;" alt="Tetra Neon">
                    <div class="card-body">
                        <h3 class="card-title h5">Tetra Neon</h3>
                        <p class="text-muted small">Paracheirodon innesi</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h5 mb-0 text-danger">€3.99</span>
                            <a href="Catalogo" class="btn btn-sm btn-outline-primary">Ver más</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="text-center mt-5">
            <button class="btn btn-outline-primary btn-lg px-5"
                onclick="window.location.href='Catalogo'">Ver Catálogo Completo →</button>
        </div>
    </section>
</main>

<footer class="footer-simple">
    <div class="footer-content">
        <div class="footer-col">
            <h4>ExoPez</h4>
            <p>Creando experiencias digitales únicas desde 2024.</p>
        </div>
        <div class="footer-col">
            <h4>Enlaces</h4>
            <a href="index.jsp">Inicio</a>
            <a href="RegistroUsuario.jsp">Registro</a>
            <a href="IniciarSesion.jsp">Inicio Sesión</a>
        </div>
        <div class="footer-col">
            <h4>Contacto</h4>
            <p class="bi bi-envelope-fill"> ikebb@plaiaundi.net</p>
        </div>
    </div>
    <div class="footer-copyright">
        <p>© 2024 ExoPez. Todos los derechos reservados.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
<script src="assets/js/script.js"></script>
</body>
</html>