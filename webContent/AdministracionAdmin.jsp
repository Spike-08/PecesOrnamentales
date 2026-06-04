<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="Model.Pez, Model.Producto, Model.Proveedor, java.util.ArrayList"%>
<%@ page import="Model.Usuario, Model.Empleado"%>
<%@ page import="DAO.PecesDAO, DAO.ProductosDAO, DAO.ProveedorDAO"%>
<%
Usuario u = (Usuario) session.getAttribute("usuario");
if (u == null || !(u instanceof Empleado)) {
	response.sendRedirect("index.jsp");
	return;
}
Empleado emp = (Empleado) u;

ArrayList<Pez> listaPeces = new ArrayList<>();
ArrayList<Producto> listaProductos = new ArrayList<>();
ArrayList<Proveedor> listaProveedores = new ArrayList<>();

try {
	PecesDAO pd = new PecesDAO();
	listaPeces = pd.mostrarPeces();
	ProductosDAO prod = new ProductosDAO();
	listaProductos = prod.listarProducto();
	ProveedorDAO provd = new ProveedorDAO();
	listaProveedores = provd.Listarproveedores();
} catch (Exception e) {
	e.printStackTrace();
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Panel Admin</title>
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
				<ul class="navbar-nav ms-auto">
					<li class="nav-item"><span class="nav-link text-white">👤
							<%=emp.getNombre()%></span></li>
					<li class="nav-item"><a class="nav-link custom-nav-link"
						href="CerrarSesion">Cerrar Sesión</a></li>
				</ul>
			</div>
		</nav>
	</header>

	<main class="container my-5">
		<h2 class="mb-4">Panel de Administración</h2>
		<%
		String res = request.getParameter("res");
		String msj = request.getParameter("msj");

		if ("ok".equals(res)) {
		%>
		<div class="alert alert-success">¡Operación realizada con éxito!</div>
		<%
		} else if ("error".equals(res)) {
		%>
		<div class="alert alert-danger">Hubo un error al procesar la
			solicitud.</div>
		<%
		} else if ("compra_exitosa".equals(msj)) {
		%>
		<div class="alert alert-primary">¡Gracias por tu compra! Tu
			pedido está en camino.</div>
		<%
		}
		%>

		<!-- TABS -->
		<ul class="nav nav-tabs mb-4" id="adminTabs">
			<li class="nav-item"><a class="nav-link active"
				data-bs-toggle="tab" href="#peces">🐟 Peces</a></li>
			<li class="nav-item"><a class="nav-link" data-bs-toggle="tab"
				href="#productos">📦 Productos</a></li>
			<li class="nav-item"><a class="nav-link" data-bs-toggle="tab"
				href="#proveedores">🚚 Proveedores</a></li>
		</ul>

		<div class="tab-content">

			<!-- TAB PECES -->
			<div class="tab-pane fade show active" id="peces">
				<div class="d-flex justify-content-between align-items-center mb-3">
					<h4>Peces</h4>
					<button class="btn btn-danger"
						onclick="mostrarForm('form-pez', 'insertar-pez')">
						<i class="bi bi-plus-circle"></i> Agregar
					</button>
				</div>
				<div id="form-pez" style="display: none;"
					class="card p-4 mb-4 shadow-sm">
					<h5 id="titulo-pez">Agregar Pez</h5>
					<form action="AdminServlet" method="POST">
						<input type="hidden" name="accion" id="accion-pez"
							value="insertarPez"><input type="hidden" name="idEspecie"
							id="idEspecie-pez" value=""> <input type="hidden"
							name="idPez" id="id-pez" value="">
						<div class="row g-3">
							<div class="col-md-4">

								<label class="form-label">Nombre común</label> <input
									type="text" name="nombreComun" id="nombreComun-pez"
									class="form-control" required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Precio</label> <input type="number"
									name="precio" id="precio-pez" class="form-control" step="0.01"
									required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Stock</label> <input type="number"
									name="stock" id="stock-pez" class="form-control" required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Imagen</label> <input type="text"
									name="imagen" id="imagen-pez" class="form-control"
									placeholder="neon.png">
							</div>
							<div class="col-md-4">
								<label class="form-label">Nombre científico</label> <input
									type="text" name="nombreCientifico" id="nombreCientifico-pez"
									class="form-control" required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Familia</label> <input type="text"
									name="familia" id="familia-pez" class="form-control" required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Dieta</label> <select name="dieta"
									class="form-select" required>
									<option value="Herbivoro">Herbívoro</option>
									<option value="Carnivoro">Carnívoro</option>
									<option value="Omnivoro">Omnívoro</option>
								</select>
							</div>
							<div class="col-md-4">
								<label class="form-label">Temperamento</label> <input
									type="text" name="temperamento" id="temperamento-pez"
									class="form-control">
							</div>
						</div>
						<div class="col-md-4">
							<label class="form-label">pH</label> <input type="number"
								name="ph" step="0.1" class="form-control" required>
						</div>
						<div class="col-md-4">
							<label class="form-label">Temperatura</label> <select
								name="temperatura" class="form-select" required>
								<option value="Fria">Fría</option>
								<option value="Templada">Templada</option>
								<option value="Calida">Cálida</option>
							</select>
						</div>
						<div class="mt-3">
							<button type="submit" class="btn btn-success">Guardar</button>
							<button type="button" class="btn btn-secondary ms-2"
								onclick="ocultarForm('form-pez')">Cancelar</button>
						</div>
					</form>
				</div>
				<table class="table table-hover align-middle">
					<thead class="table-dark">
						<tr>
							<th>ID</th>
							<th>Nombre</th>
							<th>Especie</th>
							<th>Precio</th>
							<th>Stock</th>
							<th>Acciones</th>
						</tr>
					</thead>
					<tbody>
						<%
						for (Pez p : listaPeces) {
						%>
						<tr>
							<td><%=p.getId()%></td>
							<td><%=p.getNombreComun()%></td>
							<td><%=p.getEspecie().getNombreCientifico()%></td>
							<td>$<%=p.getPrecio()%></td>
							<td><%=p.getStock()%></td>
							<td>
								<button class="btn btn-sm btn-warning me-1"
									onclick="editarPez(<%=p.getId()%>, '<%=p.getNombreComun()%>', <%=p.getPrecio()%>, <%=p.getStock()%>, '<%=p.getImagen() != null ? p.getImagen() : ""%>', <%=p.getEspecie().getId()%>)">
									<i class="bi bi-pencil"></i>
								</button> <a href="AdminServlet?accion=eliminarPez&id=<%=p.getId()%>"
								class="btn btn-sm btn-danger"
								onclick="return confirm('¿Eliminar?')"> <i
									class="bi bi-trash"></i>
							</a>
							</td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>

			<!-- TAB PRODUCTOS -->
			<div class="tab-pane fade" id="productos">
				<div class="d-flex justify-content-between align-items-center mb-3">
					<h4>Productos</h4>
					<button class="btn btn-danger"
						onclick="mostrarForm('form-producto', 'insertar-producto')">
						<i class="bi bi-plus-circle"></i> Agregar
					</button>
				</div>
				<div id="form-producto" style="display: none;"
					class="card p-4 mb-4 shadow-sm">
					<h5 id="titulo-producto">Agregar Producto</h5>
					<form action="AdminServlet" method="POST">
						<input type="hidden" name="accion" id="accion-producto"
							value="insertarProducto"> <input type="hidden"
							name="idProducto" id="id-producto" value="">
						<div class="row g-3">
							<div class="col-md-4">
								<label class="form-label">Nombre</label> <input type="text"
									name="nombre" id="nombre-producto" class="form-control"
									required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Precio</label> <input type="number"
									name="precio" id="precio-producto" class="form-control"
									step="0.01" required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Stock</label> <input type="number"
									name="stock" id="stock-producto" class="form-control" required>
							</div>
							<div class="col-md-4">
								<label class="form-label">Imagen</label> <input type="text"
									name="imagen" id="imagen-producto" class="form-control"
									placeholder="acuario.png">
							</div>
						</div>
						<div class="mt-3">
							<button type="submit" class="btn btn-success">Guardar</button>
							<button type="button" class="btn btn-secondary ms-2"
								onclick="ocultarForm('form-producto')">Cancelar</button>
						</div>
					</form>
				</div>
				<table class="table table-hover align-middle">
					<thead class="table-dark">
						<tr>
							<th>ID</th>
							<th>Nombre</th>
							<th>Precio</th>
							<th>Stock</th>
							<th>Acciones</th>
						</tr>
					</thead>
					<tbody>
						<%
						for (Producto p : listaProductos) {
						%>
						<tr>
							<td><%=p.getId()%></td>
							<td><%=p.getNombre()%></td>
							<td>$<%=p.getPrecio()%></td>
							<td><%=p.getStock()%></td>
							<td>
								<button class="btn btn-sm btn-warning me-1"
									onclick="editarProducto(<%=p.getId()%>, '<%=p.getNombre()%>', <%=p.getPrecio()%>, <%=p.getStock()%>, '<%=p.getImagen() != null ? p.getImagen() : ""%>')">
									<i class="bi bi-pencil"></i>
								</button> <a
								href="AdminServlet?accion=eliminarProducto&id=<%=p.getId()%>"
								class="btn btn-sm btn-danger"
								onclick="return confirm('¿Eliminar?')"> <i
									class="bi bi-trash"></i>
							</a>
							</td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>

			<!-- TAB PROVEEDORES -->
			<div class="tab-pane fade" id="proveedores">
				<div class="d-flex justify-content-between align-items-center mb-3">
					<h4>Proveedores</h4>
					<button class="btn btn-danger"
						onclick="mostrarForm('form-proveedor', 'insertar-proveedor')">
						<i class="bi bi-plus-circle"></i> Agregar
					</button>
				</div>
				<div id="form-proveedor" style="display: none;"
					class="card p-4 mb-4 shadow-sm">
					<h5>Agregar Proveedor</h5>
					<form action="AdminServlet" method="POST">
						<input type="hidden" name="accion" id="accion-proveedor"
							value="insertarProveedor"> <input type="hidden"
							name="idProveedor" id="id-proveedor" value="">
						<div class="row g-3">
							<div class="col-md-6">
								<label class="form-label">Nombre</label> <input type="text"
									name="nombre" id="nombre-proveedor" class="form-control"
									required>
							</div>
							<div class="col-md-6">
								<label class="form-label">Contacto</label> <input type="text"
									name="contacto" id="contacto-proveedor" class="form-control">
							</div>
						</div>
						<div class="mt-3">
							<button type="submit" class="btn btn-success">Guardar</button>
							<button type="button" class="btn btn-secondary ms-2"
								onclick="ocultarForm('form-proveedor')">Cancelar</button>
						</div>
					</form>
				</div>
				<table class="table table-hover align-middle">
					<thead class="table-dark">
						<tr>
							<th>ID</th>
							<th>Nombre</th>
							<th>Acciones</th>
						</tr>
					</thead>
					<tbody>
						<%
						for (Proveedor p : listaProveedores) {
						%>
						<tr>
							<td><%=p.getId()%></td>
							<td><%=p.getNombre()%></td>
							<td>
								<button class="btn btn-sm btn-warning me-1"
									onclick="editarProveedor(<%=p.getId()%>, '<%=p.getNombre()%>', '<%=p.getContacto() != null ? p.getContacto() : ""%>')">
									<i class="bi bi-pencil"></i>
								</button> <a
								href="AdminServlet?accion=eliminarProveedor&id=<%=p.getId()%>"
								class="btn btn-sm btn-danger"
								onclick="return confirm('¿Eliminar?')"> <i
									class="bi bi-trash"></i>
							</a>
							</td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>

		</div>
	</main>

	<script>
function mostrarForm(formId, accion) {
    document.getElementById(formId).style.display = 'block';
}
function ocultarForm(formId) {
    document.getElementById(formId).style.display = 'none';
}
function editarPez(id, nombre, precio, stock, imagen, idEspecie) {
    document.getElementById('form-pez').style.display = 'block';
    document.getElementById('titulo-pez').innerText = 'Editar Pez';
    document.getElementById('accion-pez').value = 'actualizarPez';
    document.getElementById('id-pez').value = id;
    document.getElementById('nombreComun-pez').value = nombre;
    document.getElementById('precio-pez').value = precio;
    document.getElementById('stock-pez').value = stock;
    document.getElementById('imagen-pez').value = imagen;
    document.getElementById('idEspecie-pez').value = idEspecie;
}
function editarProducto(id, nombre, precio, stock, imagen) {
    document.getElementById('form-producto').style.display = 'block';
    document.getElementById('titulo-producto').innerText = 'Editar Producto';
    document.getElementById('accion-producto').value = 'actualizarProducto';
    document.getElementById('id-producto').value = id;
    document.getElementById('nombre-producto').value = nombre;
    document.getElementById('precio-producto').value = precio;
    document.getElementById('stock-producto').value = stock;
    document.getElementById('imagen-producto').value = imagen;
}
function editarProveedor(id, nombre, contacto) {
    document.getElementById('form-proveedor').style.display = 'block';
    document.getElementById('accion-proveedor').value = 'actualizarProveedor';
    document.getElementById('id-proveedor').value = id;
    document.getElementById('nombre-proveedor').value = nombre;
    document.getElementById('contacto-proveedor').value = contacto;
}
</script>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="shah384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
		crossorigin="anonymous"></script>
</body>
</html>