<?php
require_once '../config/database.php';
verificarAdmin();

$conexion = conectarDB();
$error = '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $nombre      = trim($_POST['nombre']      ?? '');
    $apellido    = trim($_POST['apellido']    ?? '');
    $correo      = trim($_POST['correo']      ?? '');
    $ci          = trim($_POST['ci']          ?? '');
    $telefono    = trim($_POST['telefono']    ?? '');
    $direccion   = trim($_POST['direccion']   ?? '');
    $password    = $_POST['password']         ?? '';
    $tipo        = $_POST['tipo_usuario']     ?? 'estudiante';
    $curso       = trim($_POST['curso']       ?? '');

    if (empty($nombre) || empty($apellido) || empty($correo) || empty($password)) {
        $error = 'Nombre, apellido, correo y contraseña son obligatorios.';
    } elseif (!filter_var($correo, FILTER_VALIDATE_EMAIL)) {
        $error = 'El correo electrónico no es válido.';
    } elseif (strlen($password) < 6) {
        $error = 'La contraseña debe tener al menos 6 caracteres.';
    } else {
        $stmtCheck = $conexion->prepare("SELECT id FROM usuarios WHERE correo = ?");
        $stmtCheck->bind_param("s", $correo);
        $stmtCheck->execute();
        $stmtCheck->store_result();

        if ($stmtCheck->num_rows > 0) {
            $error = 'Ya existe un usuario con ese correo electrónico.';
        } else {
            $hash = password_hash($password, PASSWORD_DEFAULT);
            $stmt = $conexion->prepare("
                INSERT INTO usuarios (nombre, apellido, correo, ci, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, CURDATE())
            ");
            $stmt->bind_param("sssssssss",
                $nombre, $apellido, $correo, $ci, $hash,
                $telefono, $direccion, $tipo, $curso
            );

            if ($stmt->execute()) {
                header("Location: index.php?exito=registrado");
                exit();
            } else {
                $error = 'Error al registrar: ' . $conexion->error;
            }
        }
    }
}

include '../includes/header.php';
?>

<div class="container-fluid">
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-user-plus me-2 text-primary"></i>Nuevo Usuario</h2>
                <p class="text-muted mb-0">Registrar nuevo usuario en el sistema</p>
            </div>
            <a href="index.php" class="btn btn-secondary">
                <i class="fas fa-arrow-left me-2"></i>Volver
            </a>
        </div>
    </div>

    <?php if ($error): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fas fa-exclamation-circle me-2"></i><?php echo htmlspecialchars($error); ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <?php endif; ?>

    <div class="card">
        <div class="card-header">
            <h5 class="mb-0"><i class="fas fa-user me-2"></i>Datos del Usuario</h5>
        </div>
        <div class="card-body">
            <form method="POST" action="">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Nombre <span class="text-danger">*</span></label>
                        <input type="text" name="nombre" class="form-control"
                               value="<?php echo htmlspecialchars($_POST['nombre'] ?? ''); ?>"
                               placeholder="Nombre" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Apellido <span class="text-danger">*</span></label>
                        <input type="text" name="apellido" class="form-control"
                               value="<?php echo htmlspecialchars($_POST['apellido'] ?? ''); ?>"
                               placeholder="Apellido" required>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Correo Electrónico <span class="text-danger">*</span></label>
                        <input type="email" name="correo" class="form-control"
                               value="<?php echo htmlspecialchars($_POST['correo'] ?? ''); ?>"
                               placeholder="correo@sfs.com" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">C.I. (Carnet de Identidad)</label>
                        <input type="text" name="ci" class="form-control"
                               value="<?php echo htmlspecialchars($_POST['ci'] ?? ''); ?>"
                               placeholder="Ej: 17286567">
                        <small class="text-muted">Será la contraseña inicial.</small>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Teléfono</label>
                        <input type="text" name="telefono" class="form-control"
                               value="<?php echo htmlspecialchars($_POST['telefono'] ?? ''); ?>"
                               placeholder="70000000">
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Dirección</label>
                        <input type="text" name="direccion" class="form-control"
                               value="<?php echo htmlspecialchars($_POST['direccion'] ?? ''); ?>"
                               placeholder="Dirección">
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Tipo de Usuario <span class="text-danger">*</span></label>
                        <select name="tipo_usuario" class="form-select" required>
                            <option value="estudiante" <?php echo (($_POST['tipo_usuario'] ?? '') == 'estudiante') ? 'selected' : ''; ?>>Estudiante</option>
                            <option value="admin"      <?php echo (($_POST['tipo_usuario'] ?? '') == 'admin')      ? 'selected' : ''; ?>>Administrador</option>
                        </select>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Curso</label>
                        <select name="curso" class="form-select">
                            <option value="">Sin curso</option>
                            <?php foreach (['1A','1B','2A','2B','3A','3B','4A','4B','5A','5B','6A','6B'] as $c): ?>
                            <option value="<?php echo $c; ?>" <?php echo (($_POST['curso'] ?? '') == $c) ? 'selected' : ''; ?>>
                                <?php echo $c; ?>
                            </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Contraseña <span class="text-danger">*</span></label>
                        <input type="password" name="password" class="form-control"
                               placeholder="Mínimo 6 caracteres" required minlength="6">
                        <small class="text-muted">Se recomienda usar el C.I. como contraseña inicial.</small>
                    </div>
                </div>
                <hr>
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-custom text-white">
                        <i class="fas fa-save me-2"></i>Registrar Usuario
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
