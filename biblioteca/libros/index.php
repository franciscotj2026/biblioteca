<?php
require_once '../config/database.php';
verificarAdmin();
include '../includes/header.php';

$conexion = conectarDB();

// Mensajes
$exito = $_GET['exito'] ?? '';
$error = $_GET['error'] ?? '';

// Filtros por GET
$buscar    = trim($_GET['buscar']    ?? '');
$categoria = trim($_GET['categoria'] ?? '');
$disponible= trim($_GET['disponible']?? '');

// Obtener categorías para el select
$cats = $conexion->query("SELECT DISTINCT categoria FROM libros WHERE categoria IS NOT NULL AND categoria != '' ORDER BY categoria");

// Construir consulta con filtros
$condiciones = [];
$params      = [];
$tipos       = '';

if ($buscar !== '') {
    $like = '%' . $buscar . '%';
    $condiciones[] = "(titulo LIKE ? OR autor LIKE ? OR codigo LIKE ? OR editorial LIKE ?)";
    $params  = array_merge($params, [$like, $like, $like, $like]);
    $tipos  .= 'ssss';
}
if ($categoria !== '') {
    $condiciones[] = "categoria = ?";
    $params[]      = $categoria;
    $tipos        .= 's';
}
if ($disponible === 'si') {
    $condiciones[] = "disponible > 0";
} elseif ($disponible === 'no') {
    $condiciones[] = "disponible = 0";
}

$where = $condiciones ? 'WHERE ' . implode(' AND ', $condiciones) : '';
$sql   = "SELECT * FROM libros $where ORDER BY titulo ASC";
$stmt  = $conexion->prepare($sql);
if ($params) $stmt->bind_param($tipos, ...$params);
$stmt->execute();
$libros = $stmt->get_result();
?>

<div class="container-fluid">

    <!-- TÍTULO -->
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-book me-2 text-primary"></i>Gestión de Libros</h2>
                <p class="text-muted mb-0">Catálogo completo de la biblioteca</p>
            </div>
            <a href="registrar.php" class="btn btn-custom text-white">
                <i class="fas fa-plus me-2"></i>Agregar Libro
            </a>
        </div>
    </div>

    <!-- ALERTAS -->
    <?php if ($exito == 'registrado'): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fas fa-check-circle me-2"></i>Libro registrado exitosamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($exito == 'editado'): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fas fa-check-circle me-2"></i>Libro actualizado exitosamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($exito == 'eliminado'): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fas fa-check-circle me-2"></i>Libro eliminado exitosamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($error == 'tiene_prestamos'): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fas fa-exclamation-circle me-2"></i>No se puede eliminar: el libro tiene préstamos activos.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php endif; ?>

    <!-- FILTROS DE BÚSQUEDA -->
    <div class="card mb-3">
        <div class="card-body py-3">
            <form method="GET" action="" id="formFiltros">
                <div class="row g-2 align-items-end">
                    <!-- Búsqueda de texto -->
                    <div class="col-md-4">
                        <label class="form-label fw-semibold mb-1" style="font-size:0.82rem">
                            <i class="fas fa-search me-1 text-primary"></i>Buscar
                        </label>
                        <input type="text" name="buscar" id="inputBuscar" class="form-control"
                               placeholder="Título, autor, código, editorial..."
                               value="<?php echo htmlspecialchars($buscar); ?>"
                               autocomplete="off">
                    </div>
                    <!-- Categoría -->
                    <div class="col-md-3">
                        <label class="form-label fw-semibold mb-1" style="font-size:0.82rem">
                            <i class="fas fa-tag me-1 text-primary"></i>Categoría
                        </label>
                        <select name="categoria" class="form-select" id="selectCategoria">
                            <option value="">Todas las categorías</option>
                            <?php while ($cat = $cats->fetch_assoc()): ?>
                                <option value="<?php echo htmlspecialchars($cat['categoria']); ?>"
                                    <?php echo $categoria == $cat['categoria'] ? 'selected' : ''; ?>>
                                    <?php echo htmlspecialchars($cat['categoria']); ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <!-- Disponibilidad -->
                    <div class="col-md-2">
                        <label class="form-label fw-semibold mb-1" style="font-size:0.82rem">
                            <i class="fas fa-circle me-1 text-primary"></i>Disponibilidad
                        </label>
                        <select name="disponible" class="form-select" id="selectDisponible">
                            <option value="">Todos</option>
                            <option value="si" <?php echo $disponible == 'si' ? 'selected' : ''; ?>>Disponibles</option>
                            <option value="no" <?php echo $disponible == 'no' ? 'selected' : ''; ?>>Sin stock</option>
                        </select>
                    </div>
                    <!-- Botones -->
                    <div class="col-md-3 d-flex gap-2">
                        <button type="submit" class="btn btn-custom text-white flex-fill">
                            <i class="fas fa-search me-1"></i>Filtrar
                        </button>
                        <?php if ($buscar || $categoria || $disponible): ?>
                        <a href="index.php" class="btn btn-outline-secondary">
                            <i class="fas fa-times"></i>
                        </a>
                        <?php endif; ?>
                    </div>
                </div>
            </form>

            <!-- Indicador de filtros activos -->
            <?php if ($buscar || $categoria || $disponible): ?>
            <div class="mt-2 d-flex align-items-center gap-2 flex-wrap">
                <small class="text-muted">Filtros activos:</small>
                <?php if ($buscar): ?>
                    <span class="badge bg-primary">
                        Búsqueda: "<?php echo htmlspecialchars($buscar); ?>"
                    </span>
                <?php endif; ?>
                <?php if ($categoria): ?>
                    <span class="badge bg-secondary">
                        Categoría: <?php echo htmlspecialchars($categoria); ?>
                    </span>
                <?php endif; ?>
                <?php if ($disponible): ?>
                    <span class="badge bg-<?php echo $disponible == 'si' ? 'success' : 'danger'; ?>">
                        <?php echo $disponible == 'si' ? 'Disponibles' : 'Sin stock'; ?>
                    </span>
                <?php endif; ?>
            </div>
            <?php endif; ?>
        </div>
    </div>

    <!-- TABLA DE LIBROS -->
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h5 class="mb-0"><i class="fas fa-list me-2"></i>
                <?php if ($buscar || $categoria || $disponible): ?>
                    Resultados de búsqueda
                <?php else: ?>
                    Listado de Libros
                <?php endif; ?>
            </h5>
            <span class="badge bg-primary"><?php echo $libros->num_rows; ?> libros</span>
        </div>
        <div class="card-body">
            <?php if ($libros->num_rows > 0): ?>
            <div class="table-responsive">
                <table class="table table-hover" id="tablaLibros">
                    <thead class="table-light">
                        <tr>
                            <th>Código</th>
                            <th>Título</th>
                            <th>Autor</th>
                            <th>Editorial</th>
                            <th>Año</th>
                            <th>Categoría</th>
                            <th>Stock</th>
                            <th>Disponibles</th>
                            <th>Ubicación</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="cuerpoTabla">
                        <?php while ($libro = $libros->fetch_assoc()): ?>
                        <tr>
                            <td><code><?php echo htmlspecialchars($libro['codigo']); ?></code></td>
                            <td><strong><?php echo htmlspecialchars($libro['titulo']); ?></strong></td>
                            <td><?php echo htmlspecialchars($libro['autor']); ?></td>
                            <td><?php echo htmlspecialchars($libro['editorial'] ?? '—'); ?></td>
                            <td><?php echo $libro['anio'] ?? '—'; ?></td>
                            <td>
                                <?php if ($libro['categoria']): ?>
                                <span class="badge bg-secondary"><?php echo htmlspecialchars($libro['categoria']); ?></span>
                                <?php else: ?>—<?php endif; ?>
                            </td>
                            <td class="text-center"><?php echo $libro['stock']; ?></td>
                            <td class="text-center">
                                <?php if ($libro['disponible'] > 0): ?>
                                    <span class="badge bg-success"><?php echo $libro['disponible']; ?></span>
                                <?php else: ?>
                                    <span class="badge bg-danger">0</span>
                                <?php endif; ?>
                            </td>
                            <td><?php echo htmlspecialchars($libro['ubicacion'] ?? '—'); ?></td>
                            <td>
                                <a href="editar.php?id=<?php echo $libro['id']; ?>"
                                   class="btn btn-sm btn-warning me-1" title="Editar">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a href="eliminar.php?id=<?php echo $libro['id']; ?>"
                                   class="btn btn-sm btn-danger" title="Eliminar"
                                   onclick="return confirm('¿Eliminar el libro \'<?php echo addslashes($libro['titulo']); ?>\'?')">
                                    <i class="fas fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            </div>
            <?php else: ?>
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-search fa-4x mb-3 d-block" style="opacity:0.15"></i>
                    <?php if ($buscar || $categoria || $disponible): ?>
                        <p class="mb-3">No se encontraron libros con esos filtros.</p>
                        <a href="index.php" class="btn btn-outline-secondary btn-sm me-2">
                            <i class="fas fa-times me-1"></i>Limpiar filtros
                        </a>
                    <?php else: ?>
                        <p class="mb-3">No hay libros registrados todavía.</p>
                    <?php endif; ?>
                    <a href="registrar.php" class="btn btn-custom text-white btn-sm">
                        <i class="fas fa-plus me-1"></i>Agregar libro
                    </a>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<script>
// Búsqueda en tiempo real sobre la tabla visible
document.getElementById('inputBuscar')?.addEventListener('keyup', function () {
    const filtro = this.value.toLowerCase().trim();
    const filas  = document.querySelectorAll('#cuerpoTabla tr');
    let visibles = 0;

    filas.forEach(function (fila) {
        const texto = fila.textContent.toLowerCase();
        const mostrar = filtro === '' || texto.includes(filtro);
        fila.style.display = mostrar ? '' : 'none';
        if (mostrar) visibles++;
    });

    // Actualizar contador
    const badge = document.querySelector('.badge.bg-primary');
    if (badge) badge.textContent = visibles + ' libros';
});

// Auto-submit al cambiar categoría o disponibilidad
document.getElementById('selectCategoria')?.addEventListener('change', function () {
    document.getElementById('formFiltros').submit();
});
document.getElementById('selectDisponible')?.addEventListener('change', function () {
    document.getElementById('formFiltros').submit();
});
</script>

<?php
$conexion->close();
include '../includes/footer.php';
?>