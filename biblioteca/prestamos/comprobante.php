<?php
require_once '../config/database.php';
verificarSesion();

$conexion = conectarDB();

$id = intval($_GET['id'] ?? 0);
if ($id <= 0) {
    header("Location: index.php");
    exit();
}

// Obtener datos completos del préstamo
$stmt = $conexion->prepare("
    SELECT p.*, 
           l.titulo, l.autor, l.codigo as libro_codigo, l.editorial, l.categoria, l.ubicacion,
           u.nombre, u.apellido, u.correo, u.telefono, u.direccion, u.tipo_usuario
    FROM prestamos p
    JOIN libros l ON p.id_libro = l.id
    JOIN usuarios u ON p.id_usuario = u.id
    WHERE p.id = ?
");
$stmt->bind_param("i", $id);
$stmt->execute();
$prestamo = $stmt->get_result()->fetch_assoc();

if (!$prestamo) {
    header("Location: index.php");
    exit();
}

// Solo admin o el mismo usuario puede ver su comprobante
if ($_SESSION['tipo_usuario'] != 'admin' && $prestamo['id_usuario'] != $_SESSION['usuario_id']) {
    header("Location: index.php");
    exit();
}

$conexion->close();
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Comprobante <?php echo htmlspecialchars($prestamo['codigo_prestamo']); ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f2f5;
            padding: 30px 20px;
            color: #333;
        }

        .comprobante {
            max-width: 720px;
            margin: 0 auto;
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0,0,0,0.12);
        }

        /* ENCABEZADO */
        .comp-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 28px 36px;
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
        }
        .comp-header .logo-area { display: flex; align-items: center; gap: 14px; }
        .comp-header .logo-area i { font-size: 42px; opacity: 0.9; }
        .comp-header h2 { font-size: 1.1rem; font-weight: 700; margin-bottom: 2px; }
        .comp-header small { opacity: 0.8; font-size: 0.82rem; }
        .comp-header .codigo-area { text-align: right; }
        .comp-header .codigo-area .codigo {
            font-family: monospace;
            font-size: 1rem;
            background: rgba(255,255,255,0.2);
            padding: 6px 14px;
            border-radius: 8px;
            display: block;
            margin-bottom: 6px;
        }
        .comp-header .codigo-area small { opacity: 0.75; font-size: 0.78rem; }

        /* ESTADO BANNER */
        .estado-banner {
            padding: 10px 36px;
            font-size: 0.85rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .estado-prestado  { background: #fff3cd; color: #856404; }
        .estado-devuelto  { background: #d4edda; color: #155724; }
        .estado-vencido   { background: #f8d7da; color: #721c24; }
        .estado-extraviado{ background: #e2e3e5; color: #383d41; }

        /* CUERPO */
        .comp-body { padding: 28px 36px; }

        .seccion-titulo {
            font-size: 0.72rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #999;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .seccion-titulo i { color: #667eea; }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 24px;
        }
        .info-grid.tres { grid-template-columns: 1fr 1fr 1fr; }

        .info-item label {
            font-size: 0.75rem;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: block;
            margin-bottom: 3px;
        }
        .info-item span {
            font-size: 0.9rem;
            color: #333;
            font-weight: 500;
        }

        .divider {
            border: none;
            border-top: 1px solid #f0f0f0;
            margin: 22px 0;
        }

        /* FECHAS */
        .fechas-box {
            background: #f8f9ff;
            border-radius: 12px;
            padding: 18px 22px;
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 16px;
            margin-bottom: 24px;
        }
        .fecha-item { text-align: center; }
        .fecha-item label { font-size: 0.72rem; color: #aaa; text-transform: uppercase; letter-spacing: 0.5px; display: block; margin-bottom: 6px; }
        .fecha-item .fecha-val { font-size: 1rem; font-weight: 700; color: #333; }
        .fecha-item .fecha-val.vencida { color: #dc3545; }
        .fecha-item .fecha-val.ok { color: #28a745; }

        /* OBSERVACIONES */
        .obs-box {
            background: #fffbf0;
            border-left: 4px solid #ffc107;
            border-radius: 0 8px 8px 0;
            padding: 12px 16px;
            font-size: 0.88rem;
            color: #666;
            margin-bottom: 24px;
        }

        /* PIE */
        .comp-footer {
            background: #f8f9ff;
            padding: 18px 36px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid #eee;
        }
        .comp-footer small { color: #aaa; font-size: 0.78rem; }

        .firma-box {
            text-align: center;
            min-width: 160px;
        }
        .firma-linea {
            border-top: 1.5px solid #ccc;
            margin-bottom: 4px;
        }
        .firma-box small { font-size: 0.75rem; color: #aaa; }

        /* BOTONES (solo pantalla) */
        .acciones {
            max-width: 720px;
            margin: 20px auto 0;
            display: flex;
            gap: 10px;
            justify-content: center;
        }

        /* IMPRIMIR */
        @media print {
            body { background: white; padding: 0; }
            .comprobante { box-shadow: none; border-radius: 0; }
            .acciones { display: none !important; }
            .comp-header { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
            .estado-banner { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
            .fechas-box { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        }
    </style>
</head>
<body>

<div class="comprobante">

    <!-- ENCABEZADO -->
    <div class="comp-header">
        <div class="logo-area">
            <i class="fas fa-book-open"></i>
            <div>
                <h2>Biblioteca San Francisco Sur</h2>
                <small>Unidad Educativa San Francisco Sur</small><br>
                <small>Comprobante de Préstamo</small>
            </div>
        </div>
        <div class="codigo-area">
            <span class="codigo"><?php echo htmlspecialchars($prestamo['codigo_prestamo']); ?></span>
            <small>Fecha emisión: <?php echo date('d/m/Y H:i'); ?></small>
        </div>
    </div>

    <!-- ESTADO -->
    <?php
    $estadoClase = [
        'prestado'   => 'estado-prestado',
        'devuelto'   => 'estado-devuelto',
        'vencido'    => 'estado-vencido',
        'extraviado' => 'estado-extraviado',
    ];
    $estadoIcono = [
        'prestado'   => 'fa-clock',
        'devuelto'   => 'fa-check-circle',
        'vencido'    => 'fa-exclamation-triangle',
        'extraviado' => 'fa-times-circle',
    ];
    $clase = $estadoClase[$prestamo['estado']] ?? 'estado-prestado';
    $icono = $estadoIcono[$prestamo['estado']] ?? 'fa-clock';
    ?>
    <div class="estado-banner <?php echo $clase; ?>">
        <i class="fas <?php echo $icono; ?>"></i>
        Estado: <?php echo strtoupper($prestamo['estado']); ?>
        <?php if ($prestamo['estado'] == 'prestado' && strtotime($prestamo['fecha_limite']) < time()): ?>
            — PRÉSTAMO VENCIDO
        <?php endif; ?>
    </div>

    <!-- CUERPO -->
    <div class="comp-body">

        <!-- DATOS DEL LIBRO -->
        <div class="seccion-titulo"><i class="fas fa-book"></i> Información del Libro</div>
        <div class="info-grid">
            <div class="info-item" style="grid-column: span 2">
                <label>Título</label>
                <span style="font-size:1rem"><?php echo htmlspecialchars($prestamo['titulo']); ?></span>
            </div>
            <div class="info-item">
                <label>Autor</label>
                <span><?php echo htmlspecialchars($prestamo['autor']); ?></span>
            </div>
            <div class="info-item">
                <label>Código del libro</label>
                <span style="font-family:monospace"><?php echo htmlspecialchars($prestamo['libro_codigo']); ?></span>
            </div>
            <?php if ($prestamo['editorial']): ?>
            <div class="info-item">
                <label>Editorial</label>
                <span><?php echo htmlspecialchars($prestamo['editorial']); ?></span>
            </div>
            <?php endif; ?>
            <?php if ($prestamo['categoria']): ?>
            <div class="info-item">
                <label>Categoría</label>
                <span><?php echo htmlspecialchars($prestamo['categoria']); ?></span>
            </div>
            <?php endif; ?>
            <?php if ($prestamo['ubicacion']): ?>
            <div class="info-item">
                <label>Ubicación</label>
                <span><?php echo htmlspecialchars($prestamo['ubicacion']); ?></span>
            </div>
            <?php endif; ?>
        </div>

        <hr class="divider">

        <!-- DATOS DEL ESTUDIANTE -->
        <div class="seccion-titulo"><i class="fas fa-user"></i> Datos del Estudiante</div>
        <div class="info-grid tres">
            <div class="info-item">
                <label>Nombre completo</label>
                <span><?php echo htmlspecialchars($prestamo['nombre'] . ' ' . $prestamo['apellido']); ?></span>
            </div>
            <div class="info-item">
                <label>Correo</label>
                <span><?php echo htmlspecialchars($prestamo['correo']); ?></span>
            </div>
            <div class="info-item">
                <label>Teléfono</label>
                <span><?php echo htmlspecialchars($prestamo['telefono'] ?? '—'); ?></span>
            </div>
        </div>

        <hr class="divider">

        <!-- FECHAS -->
        <div class="seccion-titulo"><i class="fas fa-calendar"></i> Fechas del Préstamo</div>
        <div class="fechas-box">
            <div class="fecha-item">
                <label>Fecha de Préstamo</label>
                <div class="fecha-val"><?php echo date('d/m/Y', strtotime($prestamo['fecha_prestamo'])); ?></div>
            </div>
            <div class="fecha-item">
                <label>Fecha Límite</label>
                <?php $vencido = strtotime($prestamo['fecha_limite']) < time() && $prestamo['estado'] == 'prestado'; ?>
                <div class="fecha-val <?php echo $vencido ? 'vencida' : 'ok'; ?>">
                    <?php echo date('d/m/Y', strtotime($prestamo['fecha_limite'])); ?>
                    <?php if ($vencido): ?><br><small style="font-size:0.7rem">⚠ VENCIDO</small><?php endif; ?>
                </div>
            </div>
            <div class="fecha-item">
                <label>Fecha Devolución</label>
                <div class="fecha-val <?php echo $prestamo['fecha_devolucion'] ? 'ok' : ''; ?>">
                    <?php echo $prestamo['fecha_devolucion'] ? date('d/m/Y', strtotime($prestamo['fecha_devolucion'])) : '—'; ?>
                </div>
            </div>
        </div>

        <!-- OBSERVACIONES -->
        <?php if ($prestamo['observaciones']): ?>
        <div class="seccion-titulo"><i class="fas fa-sticky-note"></i> Observaciones</div>
        <div class="obs-box">
            <?php echo htmlspecialchars($prestamo['observaciones']); ?>
        </div>
        <?php endif; ?>

        <!-- CONDICIONES -->
        <div style="background:#f8f9ff; border-radius:10px; padding:14px 18px; font-size:0.78rem; color:#888; line-height:1.6">
            <strong style="color:#555">Condiciones del préstamo:</strong><br>
            El estudiante se compromete a devolver el libro en las condiciones en que fue entregado, antes o en la fecha límite indicada.
            El incumplimiento puede generar restricciones para futuros préstamos.
        </div>
    </div>

    <!-- PIE -->
    <div class="comp-footer">
        <div>
            <small>Biblioteca San Francisco Sur</small><br>
            <small>Impreso: <?php echo date('d/m/Y H:i'); ?></small>
        </div>
        <div class="firma-box">
            <div class="firma-linea"></div>
            <small>Firma del Responsable</small>
        </div>
        <div class="firma-box">
            <div class="firma-linea"></div>
            <small>Firma del Estudiante</small>
        </div>
    </div>

</div>

<!-- BOTONES -->
<div class="acciones">
    <button onclick="window.print()" class="btn btn-primary">
        <i class="fas fa-print me-2"></i>Imprimir Comprobante
    </button>
    <button onclick="window.history.back()" class="btn btn-outline-secondary">
        <i class="fas fa-arrow-left me-2"></i>Volver
    </button>
</div>

</body>
</html>
