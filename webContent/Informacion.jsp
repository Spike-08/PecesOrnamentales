<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Usuario" %>
<%
    Usuario u = (Usuario) session.getAttribute("usuario");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Información y Cuidados - ExoPez</title>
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
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="index.jsp">Inicio</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="Catalogo">Comprar Pez</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="CatalogoProducto">Productos</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link active" href="Informacion.jsp">Cuidados</a></li>
                    <li class="nav-item"><a class="nav-link custom-nav-link" href="Carrito.jsp"><i class="bi bi-cart"></i> Carrito</a></li>
                    <% if (u == null) { %>
                        <li class="nav-item"><a class="nav-link custom-nav-link" href="RegistroUsuario.jsp">Registrarse</a></li>
                        <button onclick="window.location.href='IniciarSesion.jsp'" class="btn-custom">Iniciar Sesión</button>
                    <% } else { %>
                        <a href="CerrarSesion" class="btn-custom">Cerrar Sesión</a>
                    <% } %>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="Perfil.jsp">
                            <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" fill="currentColor" class="bi bi-person-circle" viewBox="0 0 16 16">
                                <path d="M11 6a3 3 0 1 1-6 0 3 3 0 0 1 6 0"/>
                                <path fill-rule="evenodd" d="M0 8a8 8 0 1 1 16 0A8 8 0 0 1 0 8m8-7a7 7 0 0 0-5.468 11.37C3.242 11.226 4.805 10 8 10s4.757 1.225 5.468 2.37A7 7 0 0 0 8 1"/>
                            </svg>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</header>

<!-- HERO -->
<section class="hero-section" style="min-height: 50vh;">
    <div class="container text-white text-center">
        <h1 class="hero-title mb-4">🐟 Guía de Cuidados ExoPez</h1>
        <p class="lead mb-4 fs-4">Todo lo que necesitas para que tu acuario sea un éxito</p>
    </div>
</section>

<main class="container my-5">

    <!-- VIDEO -->
    <div class="row align-items-center mb-5">
        <div class="col-lg-6 mb-4 mb-lg-0">
            <h2 class="fw-bold mb-4">Observa la Vida Acuática</h2>
            <p>Un acuario saludable se nota en el movimiento. La fluidez y el color de los peces son indicadores clave de que el ecosistema está en equilibrio.</p>
            <p>Mantener este nivel de vitalidad requiere atención al detalle en la filtración y la temperatura.</p>
            <a href="Catalogo" class="btn btn-danger px-4 py-2 mt-3">Ver catálogo de peces</a>
        </div>
        <div class="col-lg-6">
            <div class="ratio ratio-16x9" style="border-radius: 20px; overflow: hidden; box-shadow: 0 15px 35px rgba(0,0,0,0.2);">
                <video controls autoplay muted loop>
                    <source src="<%= request.getContextPath() %>/assets/video/Peces_moviéndose_en_pecera_202605272224.mp4" type="video/mp4">
                    Tu navegador no soporta la reproducción de videos.
                </video>
            </div>
        </div>
    </div>

    <!-- PECES ORNAMENTALES -->
    <div class="text-center mb-4">
        <h2 class="fw-bold">🐠 Peces Ornamentales</h2>
        <p class="text-muted">Conoce las especies más populares y sus características</p>
    </div>
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div class="icon-circle mx-auto mb-3" style="width:60px;height:60px;background:rgba(220,53,69,0.1);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;">🐡</div>
                <h4 class="fw-bold">Pez Betta</h4>
                <p class="text-muted">Conocido por sus aletas vistosas y colores vibrantes. Es solitario y agresivo con otros bettas. Ideal para acuarios pequeños de 10-20L.</p>
                <span class="badge bg-danger">Carnívoro</span>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div class="icon-circle mx-auto mb-3" style="width:60px;height:60px;background:rgba(220,53,69,0.1);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;">🐟</div>
                <h4 class="fw-bold">Tetra Neón</h4>
                <p class="text-muted">Pez pequeño y pacífico con franja azul y roja brillante. Vive en cardúmenes de mínimo 6. Perfecto para acuarios comunitarios de 40L+.</p>
                <span class="badge bg-success">Omnívoro</span>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div class="icon-circle mx-auto mb-3" style="width:60px;height:60px;background:rgba(220,53,69,0.1);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;">🐠</div>
                <h4 class="fw-bold">Goldfish</h4>
                <p class="text-muted">Uno de los peces más populares. Resistente y longevo. Necesita acuarios grandes (mínimo 80L) y buena filtración por la cantidad de desechos que produce.</p>
                <span class="badge bg-success">Omnívoro</span>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div class="icon-circle mx-auto mb-3" style="width:60px;height:60px;background:rgba(220,53,69,0.1);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;">🦈</div>
                <h4 class="fw-bold">Guppy</h4>
                <p class="text-muted">Colorido y resistente, ideal para principiantes. Se reproduce fácilmente. Tolera variaciones de agua mejor que otras especies. Acuarios desde 20L.</p>
                <span class="badge bg-success">Omnívoro</span>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div class="icon-circle mx-auto mb-3" style="width:60px;height:60px;background:rgba(220,53,69,0.1);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;">🐡</div>
                <h4 class="fw-bold">Disco</h4>
                <p class="text-muted">El rey de los acuarios tropicales. Requiere agua blanda, temperatura alta (28-30°C) y excelente calidad de agua. Para acuaristas con experiencia.</p>
                <span class="badge bg-warning text-dark">Carnívoro</span>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div class="icon-circle mx-auto mb-3" style="width:60px;height:60px;background:rgba(220,53,69,0.1);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;">🐟</div>
                <h4 class="fw-bold">Corydora</h4>
                <p class="text-muted">Pez de fondo pacífico y sociable. Excelente limpiador del sustrato. Vive en grupos de 4+. Compatible con casi todas las especies pacíficas.</p>
                <span class="badge bg-success">Omnívoro</span>
            </div>
        </div>
    </div>

    <!-- INFRAESTRUCTURA -->
    <div class="text-center mb-4">
        <h2 class="fw-bold">🏗️ Infraestructura del Acuario</h2>
        <p class="text-muted">Los elementos esenciales para un acuario exitoso</p>
    </div>
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div style="font-size:40px;" class="mb-3">🪣</div>
                <h4 class="fw-bold">El Acuario</h4>
                <p class="text-muted">El tamaño mínimo recomendado es 60L. Más grande = más estable. El vidrio es más resistente que el acrílico para uso a largo plazo. Ubicarlo lejos de luz solar directa.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div style="font-size:40px;" class="mb-3">🔄</div>
                <h4 class="fw-bold">Filtración</h4>
                <p class="text-muted">El componente más importante. Debe mover el volumen total del acuario entre 4 y 10 veces por hora. Existen tres tipos: mecánica (retiene sólidos), biológica (bacterias benéficas) y química (carbón activo).</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div style="font-size:40px;" class="mb-3">🌡️</div>
                <h4 class="fw-bold">Calefacción</h4>
                <p class="text-muted">Para peces tropicales es imprescindible. El calentador debe tener 1W por litro de agua. Instalar siempre junto a un termómetro para verificar la temperatura constantemente.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div style="font-size:40px;" class="mb-3">💡</div>
                <h4 class="fw-bold">Iluminación</h4>
                <p class="text-muted">Regula el ciclo día/noche de los peces. LED es la mejor opción: bajo consumo y larga duración. 8-10 horas diarias es lo ideal. Más luz favorece algas.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div style="font-size:40px;" class="mb-3">🪨</div>
                <h4 class="fw-bold">Sustrato</h4>
                <p class="text-muted">Arena o grava fina para la mayoría de peces. Profundidad de 3-5cm. El sustrato oscuro resalta los colores. Lavar bien antes de usar para evitar enturbiamiento.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <div style="font-size:40px;" class="mb-3">🌿</div>
                <h4 class="fw-bold">Decoración y Plantas</h4>
                <p class="text-muted">Las plantas vivas absorben nitratos y producen oxígeno. Las cuevas y escondites reducen el estrés. Evitar decoraciones con bordes afilados que puedan dañar las aletas.</p>
            </div>
        </div>
    </div>

    <!-- CALIDAD DE AGUA -->
    <div class="text-center mb-4">
        <h2 class="fw-bold">💧 Calidad del Agua</h2>
        <p class="text-muted">Parámetros esenciales para mantener a tus peces sanos</p>
    </div>
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-biohazard fs-1 text-danger mb-3"></i>
                <h4 class="fw-bold">Amoniaco</h4>
                <p class="text-muted">Principal responsable de muerte de peces. Altamente tóxico, daña las branquias e impide la respiración. Debe ser 0 en todo momento.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-exclamation-triangle fs-1 text-warning mb-3"></i>
                <h4 class="fw-bold">Nitritos</h4>
                <p class="text-muted">Segundo compuesto del ciclo del nitrógeno. Muy tóxico, especialmente en acuarios nuevos que no han completado su ciclo biológico.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-funnel fs-1 text-success mb-3"></i>
                <h4 class="fw-bold">Nitrato</h4>
                <p class="text-muted">Producto final menos tóxico. Se acumula con el tiempo. En exceso causa estrés y favorece algas. Controlar con cambios parciales de agua semanales.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-droplet-half fs-1 text-primary mb-3"></i>
                <h4 class="fw-bold">pH</h4>
                <p class="text-muted">Indica acidez o alcalinidad. La estabilidad es más importante que un valor exacto. Cambios bruscos estresan a los peces aunque el valor sea correcto.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-thermometer-half fs-1 text-danger mb-3"></i>
                <h4 class="fw-bold">Temperatura</h4>
                <p class="text-muted">Los peces son de sangre fría. Su metabolismo depende del agua. Cambios bruscos son muy peligrosos — nunca más de 1°C por hora.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-gem fs-1 text-info mb-3"></i>
                <h4 class="fw-bold">Dureza</h4>
                <p class="text-muted">Cantidad de minerales (calcio y magnesio). Importante para la osmorregulación. Cada especie tiene sus preferencias de dureza ideal.</p>
            </div>
        </div>
    </div>

    <!-- NUTRICIÓN -->
    <div class="text-center mb-4">
        <h2 class="fw-bold">🍽️ Nutrición y Alimentación</h2>
        <p class="text-muted">La clave de peces activos y coloridos</p>
    </div>
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-box-seam fs-1 text-secondary mb-3"></i>
                <h4 class="fw-bold">Alimento Seco</h4>
                <p class="text-muted">Escamas para peces de superficie, gránulos según el tamaño de la boca, pastillas para peces de fondo. La base de la dieta diaria.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-snow fs-1 text-info mb-3"></i>
                <h4 class="fw-bold">Alimento Congelado</h4>
                <p class="text-muted">Larva de mosquito, artemia, daphnia. Excelente complemento nutricional. Descongelar antes de dar y no sobrealimentar.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card pez-card h-100 p-4 text-center">
                <i class="bi bi-bug fs-1 text-success mb-3"></i>
                <h4 class="fw-bold">Alimento Vivo</h4>
                <p class="text-muted">Artemia recién eclosionada para alevines, daphnia, tubifex. Estimula el instinto cazador y aporta nutrientes frescos.</p>
            </div>
        </div>
    </div>

    <!-- CTA -->
    <div class="text-center py-4" style="background:#EED9B7; border-radius:20px;">
        <h3 class="fw-bold mb-3">¿Listo para empezar tu acuario?</h3>
        <p class="mb-4">Tenemos todo lo que necesitas — peces, productos y asesoría.</p>
        <a href="Catalogo" class="btn btn-danger btn-lg me-3">Ver Peces</a>
        <a href="CatalogoProducto" class="btn btn-outline-dark btn-lg">Ver Productos</a>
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>