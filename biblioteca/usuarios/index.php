<?php
require_once '../config/database.php';
verificarAdmin();
include '../includes/header.php';

$conexion = conectarDB();

// Mensajes
$exito = $_GET['exito'] ?? '';
$error = $_GET['error'] ?? '';

// Búsqueda segura
$busqueda = trim($_GET['buscar'] ?? '');

if ($busqueda !== '') {
    $like = '%' . $busqueda . '%';
    $stmt = $conexion->prepare("
        SELECT * FROM usuarios
        WHERE nombre LIKE ? OR apellido LIKE ? OR correo LIKE ?
        ORDER BY tipo_usuario ASC, nombre ASC
    ");
    $stmt->bind_param("sss", $like, $like, $like);
    $stmt->execute();
    $usuarios = $stmt->get_result();
} else {
    $usuarios = $conexion->query("SELECT * FROM usuarios ORDER BY tipo_usuario ASC, nombre ASC");
}
?>

<div class="container-fluid">

    <!-- TÍTULO -->
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-users me-2 text-primary"></i>Gestión de Usuarios</h2>
                <p class="text-muted mb-0">Administrar administradores y estudiantes</p>
            </div>
            <a href="registrar.php" class="btn btn-custom text-white">
                <i class="fas fa-plus me-2"></i>Nuevo Usuario
            </a>
        </div>
    </div>

    <!-- ALERTAS -->
    <?php if ($exito == 'registrado'): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fas fa-check-circle me-2"></i>Usuario registrado exitosamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($exito == 'editado'): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fas fa-check-circle me-2"></i>Usuario actualizado exitosamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($exito == 'eliminado'): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fas fa-check-circle me-2"></i>Usuario eliminado exitosamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($error == 'self_delete'): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fas fa-exclamation-circle me-2"></i>No puedes eliminar tu propia cuenta.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($error == 'tiene_prestamos'): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fas fa-exclamation-circle me-2"></i>No se puede eliminar: el usuario tiene préstamos activos.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php elseif ($error): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fas fa-exclamation-circle me-2"></i>Ocurrió un error. Intenta nuevamente.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php endif; ?>

    <!-- BÚSQUEDA -->
    <div class="card mb-3">
        <div class="card-body py-3">
            <form method="GET" class="row g-2 align-items-end">
                <div class="col-md-8">
                    <input type="text" name="buscar" class="form-control"
                           placeholder="Buscar por nombre, apellido o correo..."
                           value="<?php echo htmlspecialchars($busqueda); ?>">
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-custom text-white w-100">
                        <i class="fas fa-search me-1"></i>Buscar
                    </button>
                </div>
                <?php if ($busqueda): ?>
                <div class="col-md-2">
                    <a href="index.php" class="btn btn-outline-secondary w-100">
                        <i class="fas fa-times me-1"></i>Limpiar
                    </a>
                </div>
                <?php endif; ?>
            </form>
        </div>
    </div>

    <!-- TABLA -->
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h5 class="mb-0"><i class="fas fa-list me-2"></i>Listado de Usuarios</h5>
            <span class="badge bg-primary"><?php echo $usuarios->num_rows; ?> usuarios</span>
        </div>
        <div class="card-body">
            <?php if ($usuarios->num_rows > 0): ?>
            <div class="table-responsive">
                <table class="table table-hover datatable">
                    <thead class="table-light">
                        <tr>
                            <th>Nombre</th>
                            <th>Apellido</th>
                            <th>Correo</th>
                            <th>C.I.</th><th>Teléfono</th>
                            <th>Tipo</th>
                            <th>Fecha Registro</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php while ($usuario = $usuarios->fetch_assoc()):
                            $esMiCuenta = ($usuario['id'] == $_SESSION['usuario_id']);
                        ?>
                        <tr>
                            <td><?php echo htmlspecialchars($usuario['nombre']); ?></td>
                            <td><?php echo htmlspecialchars($usuario['apellido']); ?></td>
                            <td><?php echo htmlspecialchars($usuario['correo']); ?></td>
                            <td><?php echo htmlspecialchars($usuario['ci'] ?? '—'); ?></td>
                            <td><?php echo htmlspecialchars($usuario['telefono'] ?? '—'); ?></td>
                            <td>
                                <?php if ($usuario['tipo_usuario'] == 'admin'): ?>
                                    <span class="badge bg-primary">Admin</span>
                                <?php else: ?>
                                    <span class="badge bg-info">Estudiante</span>
                                <?php endif; ?>
                                <?php if ($esMiCuenta): ?>
                                    <span class="badge bg-secondary ms-1">Tú</span>
                                <?php endif; ?>
                            </td>
                            <td><?php echo date('d/m/Y', strtotime($usuario['fecha_registro'])); ?></td>
                            <td>
                                <a href="editar.php?id=<?php echo $usuario['id']; ?>"
                                   class="btn btn-sm btn-warning me-1" title="Editar">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <?php if (!$esMiCuenta): ?>
                                <a href="eliminar.php?id=<?php echo $usuario['id']; ?>"
                                   class="btn btn-sm btn-danger" title="Eliminar"
                                   onclick="return confirm('¿Eliminar a <?php echo addslashes($usuario['nombre'] . ' ' . $usuario['apellido']); ?>?\nEsta acción no se puede deshacer.')">
                                    <i class="fas fa-trash"></i>
                                </a>
                                <?php else: ?>
                                <button class="btn btn-sm btn-danger" disabled title="No puedes eliminarte a ti mismo">
                                    <i class="fas fa-trash"></i>
                                </button>
                                <?php endif; ?>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            </div>
            <?php else: ?>
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-users fa-4x mb-3 opacity-25"></i>
                    <p class="mb-3">
                        <?php echo $busqueda ? 'No se encontraron usuarios con esa búsqueda.' : 'No hay usuarios registrados.'; ?>
                    </p>
                    <a href="registrar.php" class="btn btn-custom text-white">
                        <i class="fas fa-plus me-2"></i>Agregar usuario
                    </a>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php
$conexion->close();
include '../includes/footer.php';
?>
