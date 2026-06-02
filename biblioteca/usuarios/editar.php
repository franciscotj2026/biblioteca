<?php
require_once '../config/database.php';
verificarAdmin();


$conexion = conectarDB();
$error = '';

$id = intval($_GET['id'] ?? 0);
if ($id <= 0) {
    header("Location: index.php");
    exit();
}

// Obtener usuario actual
$stmt = $conexion->prepare("SELECT * FROM usuarios WHERE id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$usuario = $stmt->get_result()->fetch_assoc();

if (!$usuario) {
    header("Location: index.php?error=no_encontrado");
    exit();
}

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $nombre    = trim($_POST['nombre']    ?? '');
    $apellido  = trim($_POST['apellido']  ?? '');
    $correo    = trim($_POST['correo']    ?? '');
    $ci        = trim($_POST['ci']        ?? '');
    $telefono  = trim($_POST['telefono']  ?? '');
    $direccion = trim($_POST['direccion'] ?? '');
    $tipo      = $_POST['tipo_usuario']   ?? 'estudiante';
    $password  = $_POST['password']       ?? '';

    if (empty($nombre) || empty($apellido) || empty($correo)) {
        $error = 'Nombre, apellido y correo son obligatorios.';
    } elseif (!filter_var($correo, FILTER_VALIDATE_EMAIL)) {
        $error = 'El correo electrónico no es válido.';
    } elseif (!empty($password) && strlen($password) < 6) {
        $error = 'La contraseña debe tener al menos 6 caracteres.';
    } elseif (!in_array($tipo, ['admin', 'estudiante'])) {
        $error = 'Tipo de usuario no válido.';
    } else {
        // Verificar correo duplicado (excluyendo usuario actual)
        $stmtCheck = $conexion->prepare("SELECT id FROM usuarios WHERE correo = ? AND id != ?");
        $stmtCheck->bind_param("si", $correo, $id);
        $stmtCheck->execute();
        $stmtCheck->store_result();

        if ($stmtCheck->num_rows > 0) {
            $error = 'Ya existe otro usuario con ese correo electrónico.';
        } else {
            if (!empty($password)) {
                // Actualizar con nueva contraseña
                $hash = password_hash($password, PASSWORD_DEFAULT);
                $stmtUpd = $conexion->prepare("
                    UPDATE usuarios SET
                        nombre = ?, apellido = ?, correo = ?, telefono = ?,
                        direccion = ?, tipo_usuario = ?, password = ?
                    WHERE id = ?
                ");
                $stmtUpd->bind_param("sssssssi",
                    $nombre, $apellido, $correo, $telefono,
                    $direccion, $tipo, $hash, $id
                );
            } else {
                // Sin cambiar contraseña
                $stmtUpd = $conexion->prepare("
                    UPDATE usuarios SET
                        nombre = ?, apellido = ?, correo = ?, telefono = ?,
                        direccion = ?, tipo_usuario = ?
                    WHERE id = ?
                ");
                $stmtUpd->bind_param("ssssssi",
                    $nombre, $apellido, $correo, $telefono,
                    $direccion, $tipo, $id
                );
            }

            if ($stmtUpd->execute()) {
                header("Location: index.php?exito=editado");
                exit();
            } else {
                $error = 'Error al actualizar: ' . $conexion->error;
            }
        }
    }

    // Mantener valores del POST si hubo error
    $usuario = array_merge($usuario, $_POST);
}
?>


<?php include '../includes/header.php'; ?>

<div class="container-fluid">
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-user-edit me-2 text-warning"></i>Editar Usuario</h2>
                <p class="text-muted mb-0">Modificar datos del usuario</p>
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
            <h5 class="mb-0">
                <i class="fas fa-user me-2"></i>
                Editando: <strong><?php echo htmlspecialchars($usuario['nombre'] . ' ' . $usuario['apellido']); ?></strong>
            </h5>
        </div>
        <div class="card-body">
            <form method="POST" action="">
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
                        <label class="form-label fw-semibold">Correo Electrónico <span class="text-danger">*</span></label>
                        <input type="email" name="correo" class="form-control"
                               value="<?php echo htmlspecialchars($usuario['correo']); ?>" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">C.I.</label>
                        <input type="text" name="ci" class="form-control"
                               value="<?php echo htmlspecialchars($usuario['ci'] ?? ''); ?>"
                               placeholder="Carnet de Identidad">
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Teléfono</label>
                        <input type="text" name="telefono" class="form-control"
                               value="<?php echo htmlspecialchars($usuario['telefono'] ?? ''); ?>"
                               placeholder="70000000">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-8 mb-3">
                        <label class="form-label fw-semibold">Dirección</label>
                        <input type="text" name="direccion" class="form-control"
                               value="<?php echo htmlspecialchars($usuario['direccion'] ?? ''); ?>">
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Tipo de Usuario</label>
                        <select name="tipo_usuario" class="form-select"
                            <?php echo ($id == $_SESSION['usuario_id']) ? 'disabled' : ''; ?>>
                            <option value="estudiante" <?php echo $usuario['tipo_usuario'] == 'estudiante' ? 'selected' : ''; ?>>Estudiante</option>
                            <option value="admin"      <?php echo $usuario['tipo_usuario'] == 'admin'      ? 'selected' : ''; ?>>Administrador</option>
                        </select>
                        <?php if ($id == $_SESSION['usuario_id']): ?>
                            <small class="text-muted">No puedes cambiar tu propio tipo.</small>
                            <input type="hidden" name="tipo_usuario" value="<?php echo $usuario['tipo_usuario']; ?>">
                        <?php endif; ?>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Nueva Contraseña</label>
                        <input type="password" name="password" class="form-control"
                               placeholder="Dejar vacío para no cambiar" minlength="6">
                        <small class="text-muted">Mínimo 6 caracteres si deseas cambiarla.</small>
                    </div>
                </div>

                <hr>
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-warning">
                        <i class="fas fa-save me-2"></i>Guardar Cambios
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

<?php include '../includes/header.php'; ?>

