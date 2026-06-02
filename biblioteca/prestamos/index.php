<?php
require_once '../config/database.php';
verificarSesion();
include '../includes/header.php';

$conexion = conectarDB();

// Mensaje de sesión (desde devolver.php)
$mensaje = '';
$mensaje_tipo = '';
if (isset($_SESSION['mensaje'])) {
    $mensaje = $_SESSION['mensaje'];
    $mensaje_tipo = $_SESSION['mensaje_tipo'] ?? 'success';
    unset($_SESSION['mensaje']);
    unset($_SESSION['mensaje_tipo']);
}

// Obtener préstamos activos según tipo de usuario
if ($_SESSION['tipo_usuario'] == 'admin') {
    $prestamosActivos = $conexion->query("
        SELECT p.*, l.titulo, l.codigo as libro_codigo, u.nombre, u.apellido
        FROM prestamos p
        JOIN libros l ON p.id_libro = l.id
        JOIN usuarios u ON p.id_usuario = u.id
        WHERE p.estado = 'prestado'
        ORDER BY p.fecha_limite ASC
    ");
} else {
    $uid = intval($_SESSION['usuario_id']);
    $prestamosActivos = $conexion->query("
        SELECT p.*, l.titulo, l.codigo as libro_codigo, u.nombre, u.apellido
        FROM prestamos p
        JOIN libros l ON p.id_libro = l.id
        JOIN usuarios u ON p.id_usuario = u.id
        WHERE p.estado = 'prestado' AND p.id_usuario = $uid
        ORDER BY p.fecha_limite ASC
    ");
}
?>

<div class="container-fluid">

    <!-- TÍTULO -->
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-hand-holding-heart me-2 text-primary"></i>Préstamos Activos</h2>
                <p class="text-muted mb-0">Libros actualmente prestados</p>
            </div>
            <?php if ($_SESSION['tipo_usuario'] == 'admin'): ?>
            <a href="registrar.php" class="btn btn-custom text-white">
                <i class="fas fa-plus me-2"></i>Nuevo Préstamo
            </a>
            <?php endif; ?>
        </div>
    </div>

    <!-- ALERTAS -->
    <?php if ($mensaje): ?>
        <div class="alert alert-<?php echo $mensaje_tipo; ?> alert-dismissible fade show">
            <i class="fas fa-<?php echo $mensaje_tipo == 'success' ? 'check-circle' : 'exclamation-circle'; ?> me-2"></i>
            <?php echo htmlspecialchars($mensaje); ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php endif; ?>

    <!-- TABLA -->
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h5 class="mb-0"><i class="fas fa-list me-2"></i>Listado</h5>
            <span class="badge bg-warning"><?php echo $prestamosActivos->num_rows; ?> activos</span>
        </div>
        <div class="card-body">
            <?php if ($prestamosActivos->num_rows > 0): ?>
            <div class="table-responsive">
                <table class="table table-hover datatable">
                    <thead class="table-light">
                        <tr>
                            <th>Código</th>
                            <th>Libro</th>
                            <th>Usuario</th>
                            <th>Fecha Préstamo</th>
                            <th>Fecha Límite</th>
                            <th>Estado</th>
                            <th>Acción</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php while ($prestamo = $prestamosActivos->fetch_assoc()):
                            $hoy          = new DateTime();
                            $limite       = new DateTime($prestamo['fecha_limite']);
                            $diff         = $hoy->diff($limite);
                            $dias         = (int)$diff->format('%r%a'); // negativo = vencido
                        ?>
                        <tr>
                            <td><code><?php echo htmlspecialchars($prestamo['codigo_prestamo']); ?></code></td>
                            <td>
                                <strong><?php echo htmlspecialchars($prestamo['titulo']); ?></strong>
                                <br><small class="text-muted"><?php echo htmlspecialchars($prestamo['libro_codigo']); ?></small>
                            </td>
                            <td><?php echo htmlspecialchars($prestamo['nombre'] . ' ' . $prestamo['apellido']); ?></td>
                            <td><?php echo date('d/m/Y', strtotime($prestamo['fecha_prestamo'])); ?></td>
                            <td><?php echo date('d/m/Y', strtotime($prestamo['fecha_limite'])); ?></td>
                            <td>
                                <?php if ($dias < 0): ?>
                                    <span class="badge bg-danger">Vencido hace <?php echo abs($dias); ?> días</span>
                                <?php elseif ($dias <= 3): ?>
                                    <span class="badge bg-warning text-dark">Vence en <?php echo $dias; ?> días</span>
                                <?php else: ?>
                                    <span class="badge bg-success"><?php echo $dias; ?> días restantes</span>
                                <?php endif; ?>
                            </td>
                            <td>
                                <a href="comprobante.php?id=<?php echo $prestamo['id']; ?>"
                                   class="btn btn-sm btn-outline-primary me-1"
                                   target="_blank" title="Imprimir comprobante">
                                    <i class="fas fa-print"></i>
                                </a>
                                <a href="devolver.php?id=<?php echo $prestamo['id']; ?>"
                                   class="btn btn-sm btn-success"
                                   onclick="return confirm('¿Registrar devolución de:\n<?php echo addslashes($prestamo['titulo']); ?>?')">
                                    <i class="fas fa-undo-alt me-1"></i>Devolver
                                </a>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            </div>
            <?php else: ?>
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-check-circle fa-4x mb-3 opacity-25 text-success"></i>
                    <p class="mb-3">No hay préstamos activos en este momento.</p>
                    <?php if ($_SESSION['tipo_usuario'] == 'admin'): ?>
                    <a href="registrar.php" class="btn btn-custom text-white">
                        <i class="fas fa-plus me-2"></i>Registrar préstamo
                    </a>
                    <?php endif; ?>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php
$conexion->close();
include '../includes/footer.php';
?>
