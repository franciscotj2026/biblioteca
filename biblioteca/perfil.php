<?php
require_once 'config/database.php';
verificarSesion();

$conexion = conectarDB();
$error = '';
$exito = '';

$id   = intval($_SESSION['usuario_id']);
$stmt = $conexion->prepare("SELECT * FROM usuarios WHERE id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$usuario = $stmt->get_result()->fetch_assoc();

// Sincronizar curso en sesión
$_SESSION['usuario_curso'] = $usuario['curso'] ?? '';

// ── PROCESAR FORMULARIO ───────────────────────────────
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $accion = $_POST['accion'] ?? '';

    // ── DATOS PERSONALES ──────────────────────────────
    if ($accion == 'datos') {
        $nombre    = trim($_POST['nombre']    ?? '');
        $apellido  = trim($_POST['apellido']  ?? '');
        $telefono  = trim($_POST['telefono']  ?? '');
        $direccion = trim($_POST['direccion'] ?? '');
        $curso     = trim($_POST['curso']     ?? '');

        if (empty($nombre) || empty($apellido)) {
            $error = 'El nombre y apellido son obligatorios.';
        } else {
            $stmt = $conexion->prepare("
                UPDATE usuarios SET nombre=?, apellido=?, telefono=?, direccion=?, curso=?
                WHERE id=?
            ");
            $stmt->bind_param("sssssi", $nombre, $apellido, $telefono, $direccion, $curso, $id);
            if ($stmt->execute()) {
                $_SESSION['usuario_nombre'] = $nombre . ' ' . $apellido;
                $_SESSION['usuario_curso']  = $curso;
                $exito = 'Datos actualizados correctamente.';
                $usuario = array_merge($usuario, [
                    'nombre'=>$nombre,'apellido'=>$apellido,
                    'telefono'=>$telefono,'direccion'=>$direccion,'curso'=>$curso
                ]);
            } else {
                $error = 'Error al actualizar: ' . $conexion->error;
            }
        }
    }

    // ── CAMBIAR CONTRASEÑA ────────────────────────────
    if ($accion == 'password') {
        $actual    = $_POST['password_actual']    ?? '';
        $nueva     = $_POST['password_nueva']     ?? '';
        $confirmar = $_POST['password_confirmar'] ?? '';

        if (empty($actual) || empty($nueva) || empty($confirmar)) {
            $error = 'Todos los campos de contraseña son obligatorios.';
        } elseif (strlen($nueva) < 6) {
            $error = 'La nueva contraseña debe tener al menos 6 caracteres.';
        } elseif ($nueva !== $confirmar) {
            $error = 'La nueva contraseña y la confirmación no coinciden.';
        } elseif (!password_verify($actual, $usuario['password'])) {
            $error = 'La contraseña actual es incorrecta.';
        } else {
            $hash = password_hash($nueva, PASSWORD_DEFAULT);
            $stmt = $conexion->prepare("UPDATE usuarios SET password=? WHERE id=?");
            $stmt->bind_param("si", $hash, $id);
            $exito = $stmt->execute() ? 'Contraseña actualizada correctamente.' : 'Error al cambiar contraseña.';
        }
    }
}

// Mis préstamos activos
$misPrestamos = $conexion->prepare("
    SELECT p.*, l.titulo, l.codigo as libro_codigo
    FROM prestamos p JOIN libros l ON p.id_libro = l.id
    WHERE p.id_usuario = ? AND p.estado = 'prestado'
    ORDER BY p.fecha_limite ASC
");
$misPrestamos->bind_param("i", $id);
$misPrestamos->execute();
$prestamos = $misPrestamos->get_result();

include 'includes/header.php';
?>

<div class="container-fluid">

    <div class="row mb-4">
        <div class="col-12">
            <h2 class="mb-1"><i class="fas fa-user-circle me-2 text-primary"></i>Mi Perfil</h2>
            <p class="text-muted mb-0">Administra tu información personal y contraseña</p>
        </div>
    </div>

    <?php if ($exito): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fas fa-check-circle me-2"></i><?php echo htmlspecialchars($exito); ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php endif; ?>
    <?php if ($error): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fas fa-exclamation-circle me-2"></i><?php echo htmlspecialchars($error); ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php endif; ?>

    <div class="row g-4">

        <!-- COLUMNA IZQUIERDA -->
        <div class="col-md-4">

            <!-- Tarjeta de perfil -->
            <div class="card mb-4 text-center">
                <div class="card-body py-4">
                    <div style="width:90px; height:90px; border-radius:50%; background:linear-gradient(135deg,#667eea,#764ba2); margin:0 auto 16px; display:flex; align-items:center; justify-content:center;">
                        <i class="fas fa-user fa-2x text-white"></i>
                    </div>
                    <h5 class="fw-bold mb-1">
                        <?php echo htmlspecialchars($usuario['nombre'] . ' ' . $usuario['apellido']); ?>
                    </h5>
                    <p class="text-muted mb-3" style="font-size:0.88rem">
                        <?php echo htmlspecialchars($usuario['correo']); ?>
                    </p>
                    <div class="d-flex justify-content-center gap-2 flex-wrap mb-3">
                        <span class="badge bg-<?php echo $usuario['tipo_usuario'] == 'admin' ? 'primary' : 'info'; ?> px-3 py-2">
                            <?php echo ucfirst($usuario['tipo_usuario']); ?>
                        </span>
                        <?php if (!empty($usuario['curso'])): ?>
                        <span class="badge bg-success px-3 py-2">
                            <i class="fas fa-chalkboard me-1"></i><?php echo htmlspecialchars($usuario['curso']); ?>
                        </span>
                        <?php endif; ?>
                    </div>
                    <hr>
                    <div class="text-start" style="font-size:0.85rem">
                        <!-- C.I. (guardado en campo telefono) -->
                        <p class="mb-2">
                            <i class="fas fa-id-card me-2 text-primary"></i>
                            <strong>C.I.:</strong>
                            <?php echo htmlspecialchars($usuario['telefono'] ?: 'No registrado'); ?>
                        </p>
                        <p class="mb-2">
                            <i class="fas fa-map-marker-alt me-2 text-primary"></i>
                            <?php echo htmlspecialchars($usuario['direccion'] ?: 'No registrada'); ?>
                        </p>
                        <?php if (!empty($usuario['curso'])): ?>
                        <p class="mb-2">
                            <i class="fas fa-chalkboard me-2 text-primary"></i>
                            Curso: <strong><?php echo htmlspecialchars($usuario['curso']); ?></strong>
                        </p>
                        <?php endif; ?>
                        <p class="mb-0">
                            <i class="fas fa-calendar me-2 text-primary"></i>
                            Desde <?php echo date('d/m/Y', strtotime($usuario['fecha_registro'])); ?>
                        </p>
                    </div>
                </div>
            </div>

            <!-- Mis préstamos activos -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h6 class="mb-0"><i class="fas fa-book me-2 text-primary"></i>Mis Préstamos</h6>
                    <span class="badge bg-warning"><?php echo $prestamos->num_rows; ?></span>
                </div>
                <div class="card-body p-0">
                    <?php if ($prestamos->num_rows > 0): ?>
                        <?php while ($p = $prestamos->fetch_assoc()):
                            $hoy  = new DateTime();
                            $lim  = new DateTime($p['fecha_limite']);
                            $dias = (int)$hoy->diff($lim)->format('%r%a');
                        ?>
                        <div class="p-3 border-bottom">
                            <p class="mb-1 fw-semibold" style="font-size:0.88rem">
                                <?php echo htmlspecialchars($p['titulo']); ?>
                            </p>
                            <small class="text-muted">Vence: <?php echo date('d/m/Y', strtotime($p['fecha_limite'])); ?></small>
                            <div class="mt-1">
                                <?php if ($dias < 0): ?>
                                    <span class="badge bg-danger">Vencido hace <?php echo abs($dias); ?> días</span>
                                <?php elseif ($dias <= 3): ?>
                                    <span class="badge bg-warning text-dark">Vence en <?php echo $dias; ?> días</span>
                                <?php else: ?>
                                    <span class="badge bg-success"><?php echo $dias; ?> días restantes</span>
                                <?php endif; ?>
                            </div>
                        </div>
                        <?php endwhile; ?>
                    <?php else: ?>
                        <div class="text-center py-4 text-muted">
                            <i class="fas fa-check-circle fa-2x mb-2 d-block text-success" style="opacity:0.3"></i>
                            <small>Sin préstamos activos</small>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <!-- COLUMNA DERECHA -->
        <div class="col-md-8">

            <!-- Datos personales -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-id-card me-2 text-primary"></i>Datos Personales</h5>
                </div>
                <div class="card-body">
                    <form method="POST" action="">
                        <input type="hidden" name="accion" value="datos">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Nombre <span class="text-danger">*</span></label>
                                <input type="text" name="nombre" class="form-control"
                                       value="<?php echo htmlspecialchars($usuario['nombre']); ?>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Apellido <span class="text-danger">*</span></label>
                                <input type="text" name="apellido" class="form-control"
                                       value="<?php echo htmlspecialchars($usuario['apellido']); ?>" required>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Correo</label>
                                <input type="email" class="form-control"
                                       value="<?php echo htmlspecialchars($usuario['correo']); ?>" disabled>
                                <small class="text-muted">El correo no se puede cambiar.</small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <!-- El campo telefono guarda el C.I. -->
                                <label class="form-label fw-semibold">
                                    <i class="fas fa-id-card me-1 text-muted"></i>Carnet de Identidad (C.I.)
                                </label>
                                <input type="text" name="telefono" class="form-control"
                                       value="<?php echo htmlspecialchars($usuario['telefono'] ?? ''); ?>"
                                       placeholder="Número de C.I.">
                                <small class="text-muted">También es tu contraseña inicial.</small>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-8 mb-3">
                                <label class="form-label fw-semibold">Dirección</label>
                                <input type="text" name="direccion" class="form-control"
                                       value="<?php echo htmlspecialchars($usuario['direccion'] ?? ''); ?>"
                                       placeholder="Tu dirección">
                            </div>
                            <?php if ($usuario['tipo_usuario'] == 'estudiante'): ?>
                            <div class="col-md-4 mb-3">
                                <label class="form-label fw-semibold">
                                    <i class="fas fa-chalkboard me-1 text-muted"></i>Curso
                                </label>
                                <select name="curso" class="form-select">
                                    <option value="">Sin curso</option>
                                    <?php
                                    $cursos = ['1A','1B','2A','2B','3A','3B','4A','4B','5A','5B','6A','6B'];
                                    foreach ($cursos as $c):
                                    ?>
                                    <option value="<?php echo $c; ?>"
                                        <?php echo ($usuario['curso'] == $c) ? 'selected' : ''; ?>>
                                        <?php echo $c; ?>
                                    </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <?php endif; ?>
                        </div>
                        <hr>
                        <button type="submit" class="btn btn-custom text-white">
                            <i class="fas fa-save me-2"></i>Guardar Cambios
                        </button>
                    </form>
                </div>
            </div>

            <!-- Cambiar contraseña -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-lock me-2 text-warning"></i>Cambiar Contraseña</h5>
                </div>
                <div class="card-body">
                    <form method="POST" action="">
                        <input type="hidden" name="accion" value="password">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Contraseña Actual <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <input type="password" name="password_actual" class="form-control"
                                       placeholder="Tu contraseña actual (o tu C.I.)" id="passActual" required>
                                <button type="button" class="btn btn-outline-secondary toggle-pass" data-target="passActual">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Nueva Contraseña <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <input type="password" name="password_nueva" class="form-control"
                                       placeholder="Mínimo 6 caracteres" id="passNueva" required minlength="6">
                                <button type="button" class="btn btn-outline-secondary toggle-pass" data-target="passNueva">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-semibold">Confirmar Nueva Contraseña <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <input type="password" name="password_confirmar" class="form-control"
                                       placeholder="Repite la nueva contraseña" id="passConfirmar" required>
                                <button type="button" class="btn btn-outline-secondary toggle-pass" data-target="passConfirmar">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-warning">
                            <i class="fas fa-key me-2"></i>Cambiar Contraseña
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
document.querySelectorAll('.toggle-pass').forEach(function(btn) {
    btn.addEventListener('click', function() {
        const input = document.getElementById(this.dataset.target);
        const icon  = this.querySelector('i');
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    });
});
</script>

<?php
$conexion->close();
include 'includes/footer.php';
?>
