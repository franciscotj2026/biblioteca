<?php
require_once '../config/database.php';
verificarAdmin();

$conexion = conectarDB();
$error = '';

// Libros disponibles
$libros = $conexion->query("SELECT * FROM libros WHERE disponible > 0 ORDER BY titulo ASC");

// Solo estudiantes
$usuarios = $conexion->query("SELECT * FROM usuarios WHERE tipo_usuario = 'estudiante' ORDER BY nombre ASC");

// ── PROCESAR FORMULARIO ANTES DE CUALQUIER HTML ───────
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $id_libro      = intval($_POST['id_libro'] ?? 0);
    $id_usuario    = intval($_POST['id_usuario'] ?? 0);
    $fecha_limite  = trim($_POST['fecha_limite'] ?? '');
    $observaciones = trim($_POST['observaciones'] ?? '');

    if (!$id_libro || !$id_usuario || empty($fecha_limite)) {
        $error = 'Todos los campos obligatorios deben completarse.';
    } elseif ($fecha_limite <= date('Y-m-d')) {
        $error = 'La fecha límite debe ser posterior a hoy.';
    } else {
        $stmtLibro = $conexion->prepare("SELECT disponible, titulo FROM libros WHERE id = ?");
        $stmtLibro->bind_param("i", $id_libro);
        $stmtLibro->execute();
        $libro = $stmtLibro->get_result()->fetch_assoc();

        if (!$libro || $libro['disponible'] < 1) {
            $error = 'El libro seleccionado ya no está disponible.';
        } else {
            $codigo = 'PREST-' . date('Ymd') . '-' . strtoupper(substr(uniqid(), -4));

            $stmt = $conexion->prepare("
                INSERT INTO prestamos
                    (codigo_prestamo, id_libro, id_usuario, fecha_prestamo, fecha_limite, estado, observaciones)
                VALUES (?, ?, ?, CURDATE(), ?, 'prestado', ?)
            ");
            $stmt->bind_param("siiss", $codigo, $id_libro, $id_usuario, $fecha_limite, $observaciones);

            if ($stmt->execute()) {
                $stmtUpd = $conexion->prepare("UPDATE libros SET disponible = disponible - 1 WHERE id = ?");
                $stmtUpd->bind_param("i", $id_libro);
                $stmtUpd->execute();

                $_SESSION['mensaje']      = "Préstamo registrado exitosamente. Código: $codigo";
                $_SESSION['mensaje_tipo'] = 'success';
                header("Location: index.php");
                exit();
            } else {
                $error = 'Error al registrar el préstamo: ' . $conexion->error;
            }
        }
    }
}

// ── RECONSULTAR después de POST fallido para repoblar selects ──
$libros   = $conexion->query("SELECT * FROM libros WHERE disponible > 0 ORDER BY titulo ASC");
$usuarios = $conexion->query("SELECT * FROM usuarios WHERE tipo_usuario = 'estudiante' ORDER BY nombre ASC");

// ── AHORA SÍ incluir el header (HTML) ─────────────────
include '../includes/header.php';
?>

<div class="container-fluid">
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-plus-circle me-2 text-primary"></i>Nuevo Préstamo</h2>
                <p class="text-muted mb-0">Registrar préstamo de libro</p>
            </div>
            <a href="index.php" class="btn btn-secondary">
                <i class="fas fa-arrow-left me-2"></i>Volver
            </a>
        </div>
    </div>

    <?php if ($error): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fas fa-exclamation-circle me-2"></i><?php echo $error; ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php endif; ?>

    <?php if ($libros->num_rows == 0): ?>
        <div class="alert alert-warning">
            <i class="fas fa-exclamation-triangle me-2"></i>
            No hay libros disponibles para préstamo en este momento.
        </div>
    <?php endif; ?>

    <div class="card">
        <div class="card-header">
            <h5 class="mb-0"><i class="fas fa-hand-holding-heart me-2"></i>Datos del Préstamo</h5>
        </div>
        <div class="card-body">
            <form method="POST" action="">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Libro <span class="text-danger">*</span></label>
                        <select name="id_libro" class="form-select" required>
                            <option value="">Seleccionar libro disponible</option>
                            <?php while ($libro = $libros->fetch_assoc()): ?>
                                <option value="<?php echo $libro['id']; ?>"
                                    <?php echo (($_POST['id_libro'] ?? '') == $libro['id']) ? 'selected' : ''; ?>>
                                    <?php echo htmlspecialchars($libro['codigo'] . ' — ' . $libro['titulo']); ?>
                                    (<?php echo $libro['disponible']; ?> disponibles)
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Estudiante <span class="text-danger">*</span></label>
                        <select name="id_usuario" class="form-select" required>
                            <option value="">Seleccionar estudiante</option>
                            <?php while ($usuario = $usuarios->fetch_assoc()): ?>
                                <option value="<?php echo $usuario['id']; ?>"
                                    <?php echo (($_POST['id_usuario'] ?? '') == $usuario['id']) ? 'selected' : ''; ?>>
                                    <?php echo htmlspecialchars($usuario['nombre'] . ' ' . $usuario['apellido']); ?>
                                    — <?php echo htmlspecialchars($usuario['correo']); ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Fecha Límite de Devolución <span class="text-danger">*</span></label>
                        <input type="date" name="fecha_limite" class="form-control"
                               min="<?php echo date('Y-m-d', strtotime('+1 day')); ?>"
                               value="<?php echo $_POST['fecha_limite'] ?? date('Y-m-d', strtotime('+7 days')); ?>"
                               required>
                        <small class="text-muted">Por defecto: 7 días</small>
                    </div>
                    <div class="col-md-8 mb-3">
                        <label class="form-label fw-semibold">Observaciones</label>
                        <textarea name="observaciones" class="form-control" rows="2"
                                  placeholder="Condición del libro, notas especiales..."><?php echo htmlspecialchars($_POST['observaciones'] ?? ''); ?></textarea>
                    </div>
                </div>

                <hr>
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-custom text-white"
                            <?php echo $libros->num_rows == 0 ? 'disabled' : ''; ?>>
                        <i class="fas fa-save me-2"></i>Registrar Préstamo
                    </button>
                    <a href="index.php" class="btn btn-secondary">
                        <i class="fas fa-times me-2"></i>Cancelar
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<?php
$conexion->close();
include '../includes/footer.php';
?>