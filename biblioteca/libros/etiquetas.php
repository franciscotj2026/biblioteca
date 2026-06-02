<?php
date_default_timezone_set('America/La_Paz');
require_once '../config/database.php';
verificarSesion();

// Solo admin puede acceder
if ($_SESSION['tipo_usuario'] !== 'admin') {
    header("Location: ../dashboard.php");
    exit();
}

$conexion = conectarDB();

// ── FILTROS ───────────────────────────────────────────────────
$where = "1=1";
$params = [];

if (!empty($_GET['categoria'])) {
    $cat = $conexion->real_escape_string($_GET['categoria']);
    $where .= " AND categoria = '$cat'";
}
if (!empty($_GET['ids'])) {
    $ids = implode(',', array_map('intval', explode(',', $_GET['ids'])));
    $where .= " AND id IN ($ids)";
}

$libros = $conexion->query("SELECT * FROM libros WHERE $where ORDER BY categoria, titulo");
$categorias = $conexion->query("SELECT DISTINCT categoria FROM libros WHERE categoria IS NOT NULL ORDER BY categoria");

$modoImpresion = isset($_GET['imprimir']);
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Etiquetas de Libros - Biblioteca San Francisco Sur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.5/dist/JsBarcode.all.min.js"></script>
    <style>
        body { background: #f4f6f9; font-family: 'Segoe UI', sans-serif; }

        /* ── ETIQUETA DE LOMO ── */
        .etiquetas-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            padding: 20px;
        }

        .etiqueta {
            width: 4cm;
            min-height: 8cm;
            border: 1px solid #333;
            border-radius: 4px;
            background: white;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 6px 4px;
            box-shadow: 1px 1px 3px rgba(0,0,0,0.15);
            page-break-inside: avoid;
            position: relative;
            overflow: hidden;
        }

        /* Franja de color por categoría */
        .etiqueta::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 6px;
            background: var(--cat-color, #667eea);
        }

        .etiqueta .biblioteca-nombre {
            font-size: 5pt;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #444;
            text-align: center;
            margin-top: 8px;
            margin-bottom: 2px;
        }

        .etiqueta .codigo-libro {
            font-size: 7pt;
            font-weight: 800;
            color: #222;
            background: #f0f0f0;
            border-radius: 3px;
            padding: 1px 5px;
            margin-bottom: 4px;
            font-family: monospace;
        }

        .etiqueta svg.barcode {
            width: 3.4cm;
            height: 1.2cm;
            margin-bottom: 2px;
        }

        .etiqueta .categoria-badge {
            font-size: 5.5pt;
            font-weight: 700;
            text-transform: uppercase;
            color: white;
            background: var(--cat-color, #667eea);
            border-radius: 3px;
            padding: 1px 5px;
            margin-bottom: 5px;
            max-width: 100%;
            text-align: center;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .etiqueta .titulo {
            font-size: 7.5pt;
            font-weight: 700;
            color: #111;
            text-align: center;
            line-height: 1.2;
            margin-bottom: 3px;
            /* máximo 3 líneas */
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
            width: 100%;
        }

        .etiqueta .autor {
            font-size: 6pt;
            color: #555;
            text-align: center;
            font-style: italic;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            width: 100%;
            margin-bottom: 4px;
        }

        .etiqueta .anio {
            font-size: 5.5pt;
            color: #888;
            margin-top: auto;
        }

        /* ── COLORES POR CATEGORÍA ── */
        [data-cat="Matemáticas"]     { --cat-color: #e74c3c; }
        [data-cat="Ciencias"]        { --cat-color: #2ecc71; }
        [data-cat="Historia"]        { --cat-color: #e67e22; }
        [data-cat="Literatura"]      { --cat-color: #9b59b6; }
        [data-cat="Geografía"]       { --cat-color: #1abc9c; }
        [data-cat="Física"]          { --cat-color: #3498db; }
        [data-cat="Química"]         { --cat-color: #e91e63; }
        [data-cat="Biología"]        { --cat-color: #27ae60; }
        [data-cat="Tecnología"]      { --cat-color: #607d8b; }
        [data-cat="Arte"]            { --cat-color: #ff5722; }
        [data-cat="Filosofía"]       { --cat-color: #795548; }
        [data-cat="Religión"]        { --cat-color: #ff9800; }

        /* ── IMPRESIÓN ── */
        @media print {
            .no-print { display: none !important; }
            body { background: white; }
            .etiquetas-grid { padding: 0; gap: 5px; }
            .etiqueta { box-shadow: none; }
            @page { margin: 1cm; size: A4; }
        }

        /* ── PANEL DE CONTROL ── */
        .control-panel {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            padding: 20px;
            margin: 20px;
        }
    </style>
</head>
<body>

<?php if (!$modoImpresion): ?>
<!-- PANEL DE CONTROL -->
<div class="control-panel no-print">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h4 class="mb-0"><i class="fas fa-tags me-2 text-primary"></i>Etiquetas para Libros</h4>
            <small class="text-muted">Biblioteca San Francisco Sur</small>
        </div>
        <a href="../dashboard.php" class="btn btn-outline-secondary btn-sm">
            <i class="fas fa-arrow-left me-1"></i> Volver
        </a>
    </div>

    <form method="GET" class="row g-2 align-items-end">
        <div class="col-md-4">
            <label class="form-label fw-bold">Filtrar por categoría</label>
            <select name="categoria" class="form-select form-select-sm">
                <option value="">— Todas las categorías —</option>
                <?php while ($cat = $categorias->fetch_assoc()): ?>
                <option value="<?php echo htmlspecialchars($cat['categoria']); ?>"
                    <?php echo ($_GET['categoria'] ?? '') == $cat['categoria'] ? 'selected' : ''; ?>>
                    <?php echo htmlspecialchars($cat['categoria']); ?>
                </option>
                <?php endwhile; ?>
            </select>
        </div>
        <div class="col-md-4">
            <label class="form-label fw-bold">IDs específicos <small class="text-muted">(ej: 1,3,5)</small></label>
            <input type="text" name="ids" class="form-control form-control-sm"
                   placeholder="Dejar vacío = todos"
                   value="<?php echo htmlspecialchars($_GET['ids'] ?? ''); ?>">
        </div>
        <div class="col-md-4 d-flex gap-2">
            <button type="submit" class="btn btn-primary btn-sm">
                <i class="fas fa-filter me-1"></i> Filtrar
            </button>
            <button type="button" class="btn btn-success btn-sm" onclick="window.print()">
                <i class="fas fa-print me-1"></i> Imprimir
            </button>
            <a href="?" class="btn btn-outline-secondary btn-sm">
                <i class="fas fa-redo me-1"></i>
            </a>
        </div>
    </form>

    <div class="mt-2 text-muted small">
        <i class="fas fa-info-circle me-1"></i>
        Mostrando <strong><?php echo $libros->num_rows; ?></strong> libro(s).
        Cada etiqueta mide <strong>4×8 cm</strong> — ideal para el lomo del libro.
    </div>
</div>
<?php endif; ?>

<!-- ETIQUETAS -->
<div class="etiquetas-grid">
    <?php
    // Reset query
    $libros->data_seek(0);
    while ($libro = $libros->fetch_assoc()):
        $cat = htmlspecialchars($libro['categoria'] ?? 'General');
        $codigo = htmlspecialchars($libro['codigo']);
        $titulo = htmlspecialchars($libro['titulo']);
        $autor  = htmlspecialchars($libro['autor']);
        $anio   = $libro['anio'] ? htmlspecialchars($libro['anio']) : '';
        $idSvg  = 'bc_' . $libro['id'];
    ?>
    <div class="etiqueta" data-cat="<?php echo $cat; ?>">
        <div class="biblioteca-nombre">Bib. San Francisco Sur</div>
        <div class="codigo-libro"><?php echo $codigo; ?></div>
        <svg class="barcode" id="<?php echo $idSvg; ?>"></svg>
        <div class="categoria-badge"><?php echo $cat; ?></div>
        <div class="titulo"><?php echo $titulo; ?></div>
        <div class="autor"><?php echo $autor; ?></div>
        <?php if ($anio): ?>
        <div class="anio"><?php echo $anio; ?></div>
        <?php endif; ?>
    </div>
    <script>
        JsBarcode("#<?php echo $idSvg; ?>", "<?php echo addslashes($codigo); ?>", {
            format: "CODE128",
            width: 1.2,
            height: 30,
            displayValue: false,
            margin: 0
        });
    </script>
    <?php endwhile; ?>
</div>

<?php if ($libros->num_rows === 0): ?>
<div class="text-center py-5 text-muted no-print">
    <i class="fas fa-inbox fa-3x mb-3 opacity-25"></i>
    <p>No se encontraron libros con ese filtro.</p>
</div>
<?php endif; ?>

</body>
</html>
<?php $conexion->close(); ?>
