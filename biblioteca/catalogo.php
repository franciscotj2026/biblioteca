<?php
require_once 'config/database.php';
verificarSesion();

$conexion = conectarDB();

// Filtros
$buscar     = trim($_GET['buscar']     ?? '');
$categoria  = trim($_GET['categoria']  ?? '');
$disponible = trim($_GET['disponible'] ?? 'todos');

// Categorías para el filtro
$cats = $conexion->query("SELECT DISTINCT categoria FROM libros WHERE categoria IS NOT NULL AND categoria != '' ORDER BY categoria");

// Construir consulta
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

// Totales para las tarjetas
$totalLibros       = $conexion->query("SELECT COUNT(*) as t FROM libros")->fetch_assoc()['t'];
$totalDisponibles  = $conexion->query("SELECT COUNT(*) as t FROM libros WHERE disponible > 0")->fetch_assoc()['t'];
$totalNoDisp       = $conexion->query("SELECT COUNT(*) as t FROM libros WHERE disponible = 0")->fetch_assoc()['t'];

include 'includes/header.php';
?>

<style>
.libro-card {
    border: none;
    border-radius: 12px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.06);
    transition: all 0.3s;
    height: 100%;
}
.libro-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 24px rgba(0,0,0,0.12);
}
.libro-card .card-body { padding: 1.2rem; }
.libro-codigo {
    font-family: monospace;
    font-size: 0.75rem;
    color: #888;
    background: #f4f6f9;
    padding: 2px 8px;
    border-radius: 4px;
    display: inline-block;
    margin-bottom: 8px;
}
.libro-titulo {
    font-size: 0.95rem;
    font-weight: 700;
    color: #333;
    margin-bottom: 4px;
    line-height: 1.3;
}
.libro-autor {
    font-size: 0.82rem;
    color: #666;
    margin-bottom: 8px;
}
.libro-info {
    font-size: 0.8rem;
    color: #888;
    display: flex;
    flex-direction: column;
    gap: 3px;
}
.disp-badge {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 5px 12px;
    border-radius: 20px;
    font-size: 0.78rem;
    font-weight: 600;
}
.disp-si   { background: #EAF3DE; color: #3B6D11; }
.disp-no   { background: #FCEBEB; color: #A32D2D; }
.vista-btn { border-radius: 8px; font-size: 0.82rem; }
.vista-btn.activo { background: #667eea; color: white; border-color: #667eea; }
</style>

<div class="container-fluid">

    <!-- TÍTULO -->
    <div class="row mb-4">
        <div class="col-12">
            <h2 class="mb-1"><i class="fas fa-search me-2 text-primary"></i>Catálogo de Libros</h2>
            <p class="text-muted mb-0">Busca y consulta los libros disponibles en la biblioteca</p>
        </div>
    </div>

    <!-- TARJETAS RESUMEN -->
    <div class="row g-3 mb-4">
        <div class="col-4">
            <div class="card text-center py-3">
                <div class="card-body p-2">
                    <h3 class="fw-bold text-primary mb-0"><?php echo $totalLibros; ?></h3>
                    <small class="text-muted">Total libros</small>
                </div>
            </div>
        </div>
        <div class="col-4">
            <div class="card text-center py-3">
                <div class="card-body p-2">
                    <h3 class="fw-bold text-success mb-0"><?php echo $totalDisponibles; ?></h3>
                    <small class="text-muted">Disponibles</small>
                </div>
            </div>
        </div>
        <div class="col-4">
            <div class="card text-center py-3">
                <div class="card-body p-2">
                    <h3 class="fw-bold text-danger mb-0"><?php echo $totalNoDisp; ?></h3>
                    <small class="text-muted">Sin stock</small>
                </div>
            </div>
        </div>
    </div>

    <!-- BUSCADOR -->
    <div class="card mb-4">
        <div class="card-body py-3">
            <form method="GET" id="formBusqueda">
                <div class="row g-2 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label fw-semibold mb-1" style="font-size:0.82rem">
                            <i class="fas fa-search me-1 text-primary"></i>Buscar libro
                        </label>
                        <input type="text" name="buscar" class="form-control"
                               placeholder="Título, autor, código..."
                               value="<?php echo htmlspecialchars($buscar); ?>"
                               id="inputBuscar" autocomplete="off">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-semibold mb-1" style="font-size:0.82rem">
                            <i class="fas fa-tag me-1 text-primary"></i>Categoría
                        </label>
                        <select name="categoria" class="form-select" id="selCategoria">
                            <option value="">Todas</option>
                            <?php while ($cat = $cats->fetch_assoc()): ?>
                                <option value="<?php echo htmlspecialchars($cat['categoria']); ?>"
                                    <?php echo $categoria == $cat['categoria'] ? 'selected' : ''; ?>>
                                    <?php echo htmlspecialchars($cat['categoria']); ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-semibold mb-1" style="font-size:0.82rem">
                            <i class="fas fa-circle me-1 text-primary"></i>Disponibilidad
                        </label>
                        <select name="disponible" class="form-select" id="selDisponible">
                            <option value="todos" <?php echo $disponible == 'todos' ? 'selected' : ''; ?>>Todos</option>
                            <option value="si"    <?php echo $disponible == 'si'    ? 'selected' : ''; ?>>Solo disponibles</option>
                            <option value="no"    <?php echo $disponible == 'no'    ? 'selected' : ''; ?>>Sin stock</option>
                        </select>
                    </div>
                    <div class="col-md-2 d-flex gap-2">
                        <button type="submit" class="btn btn-custom text-white flex-fill">
                            <i class="fas fa-search me-1"></i>Buscar
                        </button>
                        <?php if ($buscar || $categoria || $disponible != 'todos'): ?>
                        <a href="catalogo.php" class="btn btn-outline-secondary">
                            <i class="fas fa-times"></i>
                        </a>
                        <?php endif; ?>
                    </div>
                </div>

                <!-- Toggle vista tarjetas / tabla -->
                <div class="mt-3 d-flex align-items-center gap-2">
                    <small class="text-muted me-2">Vista:</small>
                    <button type="button" class="btn btn-sm vista-btn activo" id="btnTarjetas">
                        <i class="fas fa-th me-1"></i>Tarjetas
                    </button>
                    <button type="button" class="btn btn-sm btn-outline-secondary vista-btn" id="btnTabla">
                        <i class="fas fa-list me-1"></i>Lista
                    </button>
                    <span class="ms-auto text-muted" style="font-size:0.82rem">
                        <strong id="contadorLibros"><?php echo $libros->num_rows; ?></strong> libros encontrados
                    </span>
                </div>
            </form>
        </div>
    </div>

    <!-- RESULTADOS -->
    <?php
    // Guardar resultados en array para doble vista
    $librosArr = [];
    while ($l = $libros->fetch_assoc()) $librosArr[] = $l;
    ?>

    <?php if (empty($librosArr)): ?>
        <div class="text-center py-5 text-muted">
            <i class="fas fa-search fa-4x mb-3 d-block" style="opacity:0.15"></i>
            <p class="mb-2">No se encontraron libros con esos filtros.</p>
            <a href="catalogo.php" class="btn btn-outline-secondary btn-sm">
                <i class="fas fa-times me-1"></i>Limpiar filtros
            </a>
        </div>
    <?php else: ?>

    <!-- VISTA TARJETAS -->
    <div id="vistaCards">
        <div class="row g-3">
            <?php foreach ($librosArr as $libro): ?>
            <div class="col-md-4 col-lg-3 libro-item">
                <div class="libro-card card">
                    <div class="card-body">
                        <span class="libro-codigo"><?php echo htmlspecialchars($libro['codigo']); ?></span>
                        <p class="libro-titulo"><?php echo htmlspecialchars($libro['titulo']); ?></p>
                        <p class="libro-autor"><i class="fas fa-user-edit me-1"></i><?php echo htmlspecialchars($libro['autor']); ?></p>
                        <div class="libro-info mb-3">
                            <?php if ($libro['editorial']): ?>
                            <span><i class="fas fa-building me-1"></i><?php echo htmlspecialchars($libro['editorial']); ?></span>
                            <?php endif; ?>
                            <?php if ($libro['anio']): ?>
                            <span><i class="fas fa-calendar me-1"></i><?php echo $libro['anio']; ?></span>
                            <?php endif; ?>
                            <?php if ($libro['categoria']): ?>
                            <span><i class="fas fa-tag me-1"></i><?php echo htmlspecialchars($libro['categoria']); ?></span>
                            <?php endif; ?>
                            <?php if ($libro['ubicacion']): ?>
                            <span><i class="fas fa-map-marker-alt me-1"></i><?php echo htmlspecialchars($libro['ubicacion']); ?></span>
                            <?php endif; ?>
                        </div>
                        <div class="d-flex justify-content-between align-items-center">
                            <?php if ($libro['disponible'] > 0): ?>
                                <span class="disp-badge disp-si">
                                    <i class="fas fa-check-circle"></i>
                                    <?php echo $libro['disponible']; ?> disponible<?php echo $libro['disponible'] > 1 ? 's' : ''; ?>
                                </span>
                            <?php else: ?>
                                <span class="disp-badge disp-no">
                                    <i class="fas fa-times-circle"></i> Sin stock
                                </span>
                            <?php endif; ?>
                            <small class="text-muted">Stock: <?php echo $libro['stock']; ?></small>
                        </div>
                    </div>
                </div>
            </div>
            <?php endforeach; ?>
        </div>
    </div>

    <!-- VISTA TABLA -->
    <div id="vistaTabla" style="display:none">
        <div class="card">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Código</th>
                                <th>Título</th>
                                <th>Autor</th>
                                <th>Categoría</th>
                                <th>Año</th>
                                <th>Ubicación</th>
                                <th>Disponibles</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($librosArr as $libro): ?>
                            <tr>
                                <td><code><?php echo htmlspecialchars($libro['codigo']); ?></code></td>
                                <td><strong><?php echo htmlspecialchars($libro['titulo']); ?></strong></td>
                                <td><?php echo htmlspecialchars($libro['autor']); ?></td>
                                <td><?php echo htmlspecialchars($libro['categoria'] ?? '—'); ?></td>
                                <td><?php echo $libro['anio'] ?? '—'; ?></td>
                                <td><?php echo htmlspecialchars($libro['ubicacion'] ?? '—'); ?></td>
                                <td>
                                    <?php if ($libro['disponible'] > 0): ?>
                                        <span class="badge bg-success"><?php echo $libro['disponible']; ?></span>
                                    <?php else: ?>
                                        <span class="badge bg-danger">0</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <?php endif; ?>
</div>

<script>
// Toggle vista tarjetas / tabla
const btnTarjetas = document.getElementById('btnTarjetas');
const btnTabla    = document.getElementById('btnTabla');
const vistaCards  = document.getElementById('vistaCards');
const vistaTabla  = document.getElementById('vistaTabla');

btnTarjetas?.addEventListener('click', function() {
    vistaCards.style.display = '';
    vistaTabla.style.display = 'none';
    btnTarjetas.classList.add('activo');
    btnTabla.classList.remove('activo');
    btnTabla.classList.add('btn-outline-secondary');
});

btnTabla?.addEventListener('click', function() {
    vistaCards.style.display = 'none';
    vistaTabla.style.display = '';
    btnTabla.classList.add('activo');
    btnTarjetas.classList.remove('activo');
    btnTarjetas.classList.add('btn-outline-secondary');
});

// Búsqueda en tiempo real en tarjetas
document.getElementById('inputBuscar')?.addEventListener('keyup', function() {
    const filtro  = this.value.toLowerCase().trim();
    const items   = document.querySelectorAll('.libro-item');
    let visibles  = 0;

    items.forEach(function(item) {
        const texto   = item.textContent.toLowerCase();
        const mostrar = filtro === '' || texto.includes(filtro);
        item.style.display = mostrar ? '' : 'none';
        if (mostrar) visibles++;
    });

    const contador = document.getElementById('contadorLibros');
    if (contador) contador.textContent = visibles;
});

// Auto-submit al cambiar selects
document.getElementById('selCategoria')?.addEventListener('change', function() {
    document.getElementById('formBusqueda').submit();
});
document.getElementById('selDisponible')?.addEventListener('change', function() {
    document.getElementById('formBusqueda').submit();
});
</script>

<?php
$conexion->close();
include 'includes/footer.php';
?>
