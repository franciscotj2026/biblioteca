<?php
require_once '../config/database.php';
verificarAdmin();


$conexion = conectarDB();
$error = '';

// Obtener categorías para el select
$categorias = $conexion->query("SELECT nombre FROM categorias ORDER BY nombre");

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $codigo     = trim($_POST['codigo'] ?? '');
    $titulo     = trim($_POST['titulo'] ?? '');
    $autor      = trim($_POST['autor'] ?? '');
    $editorial  = trim($_POST['editorial'] ?? '');
    $anio       = intval($_POST['anio'] ?? 0);
    $categoria  = trim($_POST['categoria'] ?? '');
    $stock      = intval($_POST['stock'] ?? 1);
    $ubicacion  = trim($_POST['ubicacion'] ?? '');

    if (empty($codigo) || empty($titulo) || empty($autor)) {
        $error = 'Los campos Código, Título y Autor son obligatorios.';
    } elseif ($stock < 1) {
        $error = 'El stock debe ser al menos 1.';
    } else {
        // Verificar código duplicado
        $stmtCheck = $conexion->prepare("SELECT id FROM libros WHERE codigo = ?");
        $stmtCheck->bind_param("s", $codigo);
        $stmtCheck->execute();
        $stmtCheck->store_result();

        if ($stmtCheck->num_rows > 0) {
            $error = "Ya existe un libro con el código <strong>$codigo</strong>.";
        } else {
            $stmt = $conexion->prepare("
                INSERT INTO libros (codigo, titulo, autor, editorial, anio, categoria, stock, disponible, ubicacion)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            ");
            $stmt->bind_param("ssssissis",
                $codigo, $titulo, $autor, $editorial,
                $anio, $categoria, $stock, $stock, $ubicacion
            );

            if ($stmt->execute()) {
                header("Location: index.php?exito=registrado");
                exit();
            } else {
                $error = 'Error al registrar el libro: ' . $conexion->error;
            }
        }
    }
}
?>


<?php include '../includes/header.php'; ?>

<div class="container-fluid">
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-plus-circle me-2 text-primary"></i>Agregar Libro</h2>
                <p class="text-muted mb-0">Registrar un nuevo libro al catálogo</p>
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
            <h5 class="mb-0"><i class="fas fa-book me-2"></i>Datos del Libro</h5>
        </div>
        <div class="card-body">
            <form method="POST" action="">
                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Código <span class="text-danger">*</span></label>
                        <input type="text" name="codigo" class="form-control"
                               placeholder="Ej: LIB006"
                               value="<?php echo htmlspecialchars($_POST['codigo'] ?? ''); ?>"
                               required>
                        <small class="text-muted">Debe ser único</small>
                    </div>
                    <div class="col-md-8 mb-3">
                        <label class="form-label fw-semibold">Título <span class="text-danger">*</span></label>
                        <input type="text" name="titulo" class="form-control"
                               placeholder="Título completo del libro"
                               value="<?php echo htmlspecialchars($_POST['titulo'] ?? ''); ?>"
                               required>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Autor <span class="text-danger">*</span></label>
                        <input type="text" name="autor" class="form-control"
                               placeholder="Nombre del autor"
                               value="<?php echo htmlspecialchars($_POST['autor'] ?? ''); ?>"
                               required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Editorial</label>
                        <input type="text" name="editorial" class="form-control"
                               placeholder="Editorial"
                               value="<?php echo htmlspecialchars($_POST['editorial'] ?? ''); ?>">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Año</label>
                        <input type="number" name="anio" class="form-control"
                               min="1000" max="<?php echo date('Y'); ?>"
                               placeholder="<?php echo date('Y'); ?>"
                               value="<?php echo htmlspecialchars($_POST['anio'] ?? ''); ?>">
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Categoría</label>
                        <select name="categoria" class="form-select">
                            <option value="">Sin categoría</option>
                            <?php while ($cat = $categorias->fetch_assoc()): ?>
                                <option value="<?php echo htmlspecialchars($cat['nombre']); ?>"
                                    <?php echo (($_POST['categoria'] ?? '') == $cat['nombre']) ? 'selected' : ''; ?>>
                                    <?php echo htmlspecialchars($cat['nombre']); ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                    <div class="col-md-2 mb-3">
                        <label class="form-label fw-semibold">Stock <span class="text-danger">*</span></label>
                        <input type="number" name="stock" class="form-control"
                               min="1" value="<?php echo htmlspecialchars($_POST['stock'] ?? '1'); ?>"
                               required>
                        <small class="text-muted">Copias totales</small>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-semibold">Ubicación</label>
                        <input type="text" name="ubicacion" class="form-control"
                               placeholder="Ej: Estante A1"
                               value="<?php echo htmlspecialchars($_POST['ubicacion'] ?? ''); ?>">
                    </div>
                </div>

                <hr>
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-custom text-white">
                        <i class="fas fa-save me-2"></i>Guardar Libro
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