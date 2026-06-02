<?php
require_once '../config/database.php';
verificarSesion();
include '../includes/header.php';

$conexion = conectarDB();

// Filtros seguros
$filtro_estado  = $_GET['estado']  ?? '';
$filtro_usuario = intval($_GET['usuario'] ?? 0);

// Construir condiciones con parámetros
$condiciones = [];
$params      = [];
$tipos       = '';

// Estudiante solo ve sus propios préstamos
if ($_SESSION['tipo_usuario'] != 'admin') {
    $condiciones[] = "p.id_usuario = ?";
    $params[]      = intval($_SESSION['usuario_id']);
    $tipos        .= 'i';
} elseif ($filtro_usuario > 0) {
    $condiciones[] = "p.id_usuario = ?";
    $params[]      = $filtro_usuario;
    $tipos        .= 'i';
}

$estados_validos = ['prestado', 'devuelto', 'vencido', 'extraviado'];
if ($filtro_estado && in_array($filtro_estado, $estados_validos)) {
    $condiciones[] = "p.estado = ?";
    $params[]      = $filtro_estado;
    $tipos        .= 's';
}

$where = $condiciones ? 'WHERE ' . implode(' AND ', $condiciones) : '';

$sql = "
    SELECT p.*, l.titulo, l.codigo as libro_codigo, u.nombre, u.apellido
    FROM prestamos p
    JOIN libros l ON p.id_libro = l.id
    JOIN usuarios u ON p.id_usuario = u.id
    $where
    ORDER BY p.fecha_prestamo DESC
";

$stmt = $conexion->prepare($sql);
if ($params) {
    $stmt->bind_param($tipos, ...$params);
}
$stmt->execute();
$prestamos = $stmt->get_result();

// Usuarios para el filtro (solo admin)
$usuarios = null;
if ($_SESSION['tipo_usuario'] == 'admin') {
    $usuarios = $conexion->query("SELECT id, nombre, apellido FROM usuarios WHERE tipo_usuario = 'estudiante' ORDER BY nombre");
}
?>

<div class="container-fluid">

    <!-- TÍTULO -->
    <div class="row mb-4">
        <div class="col-12">
            <h2 class="mb-1"><i class="fas fa-history me-2 text-primary"></i>Historial de Préstamos</h2>
            <p class="text-muted mb-0">Registro completo de todos los préstamos</p>
        </div>
    </div>

    <!-- FILTROS -->
    <div class="card mb-4">
        <div class="card-body py-3">
            <form method="GET" class="row g-2 align-items-end">
                <div class="col-md-3">
                    <label class="form-label fw-semibold mb-1">Estado</label>
                    <select name="estado" class="form-select">
                        <option value="">Todos los estados</option>
                        <option value="prestado"   <?php echo $filtro_estado == 'prestado'   ? 'selected' : ''; ?>>Prestado</option>
                        <option value="devuelto"   <?php echo $filtro_estado == 'devuelto'   ? 'selected' : ''; ?>>Devuelto</option>
                        <option value="vencido"    <?php echo $filtro_estado == 'vencido'    ? 'selected' : ''; ?>>Vencido</option>
                        <option value="extraviado" <?php echo $filtro_estado == 'extraviado' ? 'selected' : ''; ?>>Extraviado</option>
                    </select>
                </div>

                <?php if ($_SESSION['tipo_usuario'] == 'admin' && $usuarios): ?>
                <div class="col-md-4">
                    <label class="form-label fw-semibold mb-1">Estudiante</label>
                    <select name="usuario" class="form-select">
                        <option value="">Todos los estudiantes</option>
                        <?php while ($u = $usuarios->fetch_assoc()): ?>
                            <option value="<?php echo $u['id']; ?>"
                                <?php echo $filtro_usuario == $u['id'] ? 'selected' : ''; ?>>
                                <?php echo htmlspecialchars($u['nombre'] . ' ' . $u['apellido']); ?>
                            </option>
                        <?php endwhile; ?>
                    </select>
                </div>
                <?php endif; ?>

                <div class="col-md-2">
                    <button type="submit" class="btn btn-custom text-white w-100">
                        <i class="fas fa-filter me-1"></i>Filtrar
                    </button>
                </div>
                <div class="col-md-2">
                    <a href="historial.php" class="btn btn-outline-secondary w-100">
                        <i class="fas fa-times me-1"></i>Limpiar
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- TABLA -->
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h5 class="mb-0"><i class="fas fa-list me-2"></i>Resultados</h5>
            <span class="badge bg-primary"><?php echo $prestamos->num_rows; ?> registros</span>
        </div>
        <div class="card-body">
            <?php if ($prestamos->num_rows > 0): ?>
            <div class="table-responsive">
                <table class="table table-hover datatable">
                    <thead class="table-light">
                        <tr>
                            <th>Código</th>
                            <th>Libro</th>
                            <th>Usuario</th>
                            <th>Fecha Préstamo</th>
                            <th>Fecha Límite</th>
                            <th>Fecha Devolución</th>
                            <th>Estado</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php while ($prestamo = $prestamos->fetch_assoc()):
                            $badges = [
                                'prestado'   => 'warning',
                                'devuelto'   => 'success',
                                'vencido'    => 'danger',
                                'extraviado' => 'dark',
                            ];
                            $color = $badges[$prestamo['estado']] ?? 'secondary';
                        ?>
                        <tr>
                            <td><code><?php echo htmlspecialchars($prestamo['codigo_prestamo']); ?></code></td>
                            <td>
                                <?php echo htmlspecialchars($prestamo['titulo']); ?>
                                <br><small class="text-muted"><?php echo htmlspecialchars($prestamo['libro_codigo']); ?></small>
                            </td>
                            <td><?php echo htmlspecialchars($prestamo['nombre'] . ' ' . $prestamo['apellido']); ?></td>
                            <td><?php echo date('d/m/Y', strtotime($prestamo['fecha_prestamo'])); ?></td>
                            <td><?php echo date('d/m/Y', strtotime($prestamo['fecha_limite'])); ?></td>
                            <td>
                                <?php echo $prestamo['fecha_devolucion']
                                    ? date('d/m/Y', strtotime($prestamo['fecha_devolucion']))
                                    : '<span class="text-muted">—</span>'; ?>
                            </td>
                            <td>
                                <span class="badge bg-<?php echo $color; ?>">
                                    <?php echo ucfirst($prestamo['estado']); ?>
                                </span>
                            </td>
                            <td>
                                <a href="comprobante.php?id=<?php echo $prestamo['id']; ?>"
                                   class="btn btn-sm btn-outline-primary"
                                   target="_blank" title="Ver comprobante">
                                    <i class="fas fa-print"></i>
                                </a>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            </div>
            <?php else: ?>
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-search fa-4x mb-3 opacity-25"></i>
                    <p class="mb-0">No se encontraron préstamos con los filtros seleccionados.</p>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php
$conexion->close();
include '../includes/footer.php';
?>
