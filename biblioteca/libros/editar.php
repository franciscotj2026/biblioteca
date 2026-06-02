<?php
require_once '../config/database.php';
verificarAdmin();


$conexion = conectarDB();
$error = '';

// Obtener ID del libro
$id = intval($_GET['id'] ?? 0);
if ($id <= 0) {
    header("Location: index.php");
    exit();
}

// Obtener datos actuales del libro
$stmt = $conexion->prepare("SELECT * FROM libros WHERE id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$resultado = $stmt->get_result();
$libro = $resultado->fetch_assoc();

if (!$libro) {
    header("Location: index.php?error=no_encontrado");
    exit();
}

// Obtener categorías
$categorias = $conexion->query("SELECT nombre FROM categorias ORDER BY nombre");

// Procesar formulario
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $codigo    = trim($_POST['codigo'] ?? '');
    $titulo    = trim($_POST['titulo'] ?? '');
    $autor     = trim($_POST['autor'] ?? '');
    $editorial = trim($_POST['editorial'] ?? '');
    $anio      = intval($_POST['anio'] ?? 0);
    $categoria = trim($_POST['categoria'] ?? '');
    $stock     = intval($_POST['stock'] ?? 1);
    $ubicacion = trim($_POST['ubicacion'] ?? '');

    if (empty($codigo) || empty($titulo) || empty($autor)) {
        $error = 'Los campos Código, Título y Autor son obligatorios.';
    } elseif ($stock < 1) {
        $error = 'El stock debe ser al menos 1.';
    } else {
        // Verificar código duplicado (excluyendo el libro actual)
        $stmtCheck = $conexion->prepare("SELECT id FROM libros WHERE codigo = ? AND id != ?");
        $stmtCheck->bind_param("si", $codigo, $id);
        $stmtCheck->execute();
        $stmtCheck->store_result();

        if ($stmtCheck->num_rows > 0) {
            $error = "Ya existe otro libro con el código <strong>$codigo</strong>.";
        } else {
            // Calcular nuevo disponible proporcionalmente
            $diferencia  = $stock - $libro['stock'];
            $nuevaDisp   = max(0, $libro['disponible'] + $diferencia);

            $stmtUpdate = $conexion->prepare("
                UPDATE libros SET
                    codigo = ?, titulo = ?, autor = ?, editorial = ?,
                    anio = ?, categoria = ?, stock = ?, disponible = ?, ubicacion = ?
                WHERE id = ?
            ");
            $stmtUpdate->bind_param("ssssissisi",
                $codigo, $titulo, $autor, $editorial,
                $anio, $categoria, $stock, $nuevaDisp, $ubicacion, $id
            );

            if ($stmtUpdate->execute()) {
                header("Location: index.php?exito=editado");
                exit();
            } else {
                $error = 'Error al actualizar: ' . $conexion->error;
            }
        }
    }

    // Si hubo error, actualizar $libro con los valores del POST para mantenerlos
    $libro = array_merge($libro, $_POST);
}
?>


<?php include '../includes/header.php'; ?>

<div class="container-fluid">
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-edit me-2 text-warning"></i>Editar Libro</h2>
                <p class="text-muted mb-0">Modificar datos del libro</p>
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

    <div class="card">
        <div class="card-header">
            <h5 class="mb-0">
                <i class="fas fa-book me-2"></i>
                Editando: <strong><?php echo htmlspecialchars($libro['titulo']); ?></strong>
            </h5>
        </div>
        <div class="card-body">
            <form method="POST" action="">
                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Código <span class="text-danger">*</span></label>
                        <input type="text" name="codigo" class="form-control"
                               value="<?php echo htmlspecialchars($libro['codigo']); ?>" required>
                    </div>
                    <div class="col-md-8 mb-3">
                        <label class="form-label fw-semibold">Título <span class="text-danger">*</span></label>
                        <input type="text" name="titulo" class="form-control"
                               value="<?php echo htmlspecialchars($libro['titulo']); ?>" required>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Autor <span class="text-danger">*</span></label>
                        <input type="text" name="autor" class="form-control"
                               value="<?php echo htmlspecialchars($libro['autor']); ?>" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Editorial</label>
                        <input type="text" name="editorial" class="form-control"
                               value="<?php echo htmlspecialchars($libro['editorial'] ?? ''); ?>">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Año</label>
                        <input type="number" name="anio" class="form-control"
                               min="1000" max="<?php echo date('Y'); ?>"
                               value="<?php echo $libro['anio'] ?? ''; ?>">
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Categoría</label>
                        <select name="categoria" class="form-select">
                            <option value="">Sin categoría</option>
                            <?php while ($cat = $categorias->fetch_assoc()): ?>
                                <option value="<?php echo htmlspecialchars($cat['nombre']); ?>"
                                    <?php echo ($libro['categoria'] == $cat['nombre']) ? 'selected' : ''; ?>>
                                    <?php echo htmlspecialchars($cat['nombre']); ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <div class="col-md-2 mb-3">
                        <label class="form-label fw-semibold">Stock <span class="text-danger">*</span></label>
                        <input type="number" name="stock" class="form-control"
                               min="1" value="<?php echo $libro['stock']; ?>" required>
                        <small class="text-muted">Disponibles: <?php echo $libro['disponible']; ?></small>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Ubicación</label>
                        <input type="text" name="ubicacion" class="form-control"
                               value="<?php echo htmlspecialchars($libro['ubicacion'] ?? ''); ?>"
                               placeholder="Ej: Estante A1">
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