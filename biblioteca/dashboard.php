<?php
date_default_timezone_set('America/La_Paz'); // Bolivia UTC-4
require_once 'config/database.php';
verificarSesion();

$conexion = conectarDB();

// Obtener curso actualizado de la BD en cada carga
$uid_actual = intval($_SESSION['usuario_id']);
$res_curso  = $conexion->prepare("SELECT curso FROM usuarios WHERE id = ?");
$res_curso->bind_param("i", $uid_actual);
$res_curso->execute();
$row_curso = $res_curso->get_result()->fetch_assoc();
$curso_actual = $row_curso['curso'] ?? '';
$_SESSION['usuario_curso'] = $curso_actual; // sincronizar sesión

// ── ESTADÍSTICAS ──────────────────────────────────────
$totalLibros       = $conexion->query("SELECT COALESCE(SUM(stock),0) as t FROM libros")->fetch_assoc()['t'];
$totalUsuarios     = $conexion->query("SELECT COUNT(*) as t FROM usuarios WHERE tipo_usuario = 'estudiante'")->fetch_assoc()['t'];
$prestamosActivos  = $conexion->query("SELECT COUNT(*) as t FROM prestamos WHERE estado = 'prestado'")->fetch_assoc()['t'];
$prestamosVencidos = $conexion->query("SELECT COUNT(*) as t FROM prestamos WHERE estado = 'vencido' OR (estado = 'prestado' AND fecha_limite < CURDATE())")->fetch_assoc()['t'];
$librosDisponibles = $conexion->query("SELECT COALESCE(SUM(disponible),0) as t FROM libros")->fetch_assoc()['t'];
$prestamosHoy      = $conexion->query("SELECT COUNT(*) as t FROM prestamos WHERE fecha_prestamo = CURDATE()")->fetch_assoc()['t'];

// ── PRÉSTAMOS POR MES ─────────────────────────────────
$porMes = $conexion->query("
    SELECT MONTH(fecha_prestamo) as num, MONTHNAME(fecha_prestamo) as mes, COUNT(*) as total
    FROM prestamos WHERE YEAR(fecha_prestamo) = YEAR(CURDATE())
    GROUP BY MONTH(fecha_prestamo), MONTHNAME(fecha_prestamo)
    ORDER BY MONTH(fecha_prestamo)
");
$mesesES = ['January'=>'Ene','February'=>'Feb','March'=>'Mar','April'=>'Abr',
            'May'=>'May','June'=>'Jun','July'=>'Jul','August'=>'Ago',
            'September'=>'Sep','October'=>'Oct','November'=>'Nov','December'=>'Dic'];
$meses = []; $totalesMes = [];
while ($r = $porMes->fetch_assoc()) {
    $meses[]      = $mesesES[$r['mes']] ?? $r['mes'];
    $totalesMes[] = (int)$r['total'];
}

// ── LIBROS MÁS PRESTADOS ─────────────────────────────
$masPopulares = $conexion->query("
    SELECT l.titulo, COUNT(p.id) as total
    FROM libros l
    LEFT JOIN prestamos p ON l.id = p.id_libro
    GROUP BY l.id, l.titulo
    ORDER BY total DESC LIMIT 5
");
$titulosTop = []; $totalesTop = [];
while ($r = $masPopulares->fetch_assoc()) {
    $titulosTop[] = $r['titulo'];
    $totalesTop[] = (int)$r['total'];
}
$maxTop = max($totalesTop ?: [1]);

// ── PRÉSTAMOS RECIENTES ───────────────────────────────
$recientes = $conexion->query("
    SELECT p.codigo_prestamo, p.estado, p.fecha_limite,
           l.titulo, u.nombre, u.apellido
    FROM prestamos p
    JOIN libros l ON p.id_libro = l.id
    JOIN usuarios u ON p.id_usuario = u.id
    ORDER BY p.id DESC LIMIT 8
");

include 'includes/header.php';
?>

<style>
/* ── TARJETAS DE ESTADÍSTICAS ── */
.stat-card {
    border: none;
    border-radius: 16px;
    padding: 1.5rem 1.6rem;
    height: 100%;
    color: white;
    position: relative;
    overflow: hidden;
    box-shadow: 0 6px 20px rgba(0,0,0,0.15);
    transition: transform 0.25s, box-shadow 0.25s;
}
.stat-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 32px rgba(0,0,0,0.2);
}
/* Círculo decorativo */
.stat-card::after {
    content: '';
    position: absolute;
    top: -20px; right: -20px;
    width: 100px; height: 100px;
    border-radius: 50%;
    background: rgba(255,255,255,0.12);
}
.stat-card::before {
    content: '';
    position: absolute;
    bottom: -30px; right: 20px;
    width: 70px; height: 70px;
    border-radius: 50%;
    background: rgba(255,255,255,0.08);
}
.card-blue   { background: linear-gradient(135deg, #4e73df 0%, #224abe 100%); }
.card-green  { background: linear-gradient(135deg, #1cc88a 0%, #13855c 100%); }
.card-amber  { background: linear-gradient(135deg, #f6c23e 0%, #dda20a 100%); }
.card-red    { background: linear-gradient(135deg, #e74a3b 0%, #be2617 100%); }

.stat-icon {
    font-size: 2.8rem;
    opacity: 0.25;
    position: absolute;
    right: 16px;
    top: 50%;
    transform: translateY(-50%);
}
.stat-val { font-size: 2.4rem; font-weight: 700; line-height: 1; color: white; }
.stat-lbl { font-size: 0.78rem; color: rgba(255,255,255,0.85); margin-top: 5px; text-transform: uppercase; letter-spacing: 0.8px; font-weight: 600; }
.stat-sub { font-size: 0.78rem; margin-top: 10px; display: flex; align-items: center; gap: 5px; color: rgba(255,255,255,0.8); }

/* ── BANNER CURSO ── */
.curso-banner {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 14px;
    padding: 18px 26px;
    color: white;
    display: flex;
    align-items: center;
    gap: 18px;
    margin-bottom: 8px;
    box-shadow: 0 4px 16px rgba(102,126,234,0.35);
}
.curso-banner i { font-size: 2.2rem; opacity: 0.85; flex-shrink: 0; }
.curso-banner .curso-num { font-size: 2rem; font-weight: 700; line-height: 1; }
.curso-banner .curso-sub { font-size: 0.82rem; opacity: 0.8; margin-top: 3px; }

/* ── BARRAS LIBROS ── */
.bar-name { font-size: 0.88rem; color: #444; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 190px; }
.bar-bg   { background: #eef0f5; border-radius: 4px; height: 7px; overflow: hidden; margin-top: 5px; }
.bar-fill { height: 7px; border-radius: 4px; background: linear-gradient(90deg,#667eea,#764ba2); transition: width 0.6s ease; }

/* ── TABLA ── */
.table-clean th { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.5px; color: #999; font-weight: 600; border-bottom: 1px solid #f0f0f0; padding: 10px 14px; }
.table-clean td { padding: 12px 14px; border-bottom: 1px solid #f8f8f8; vertical-align: middle; font-size: 0.88rem; }
.table-clean tr:last-child td { border-bottom: none; }
.table-clean tr:hover td { background: #fafbff; }
.pill { display: inline-block; padding: 3px 12px; border-radius: 20px; font-size: 0.75rem; font-weight: 600; }
.pill-green { background: #EAF3DE; color: #3B6D11; }
.pill-amber { background: #FAEEDA; color: #854F0B; }
.pill-red   { background: #FCEBEB; color: #A32D2D; }
.pill-gray  { background: #F1EFE8; color: #5F5E5A; }
</style>

<div class="container-fluid">

    <!-- ENCABEZADO -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="mb-1" style="font-size:1.4rem; font-weight:700; color:#333">
                <i class="fas fa-tachometer-alt me-2" style="color:#667eea"></i>Dashboard
            </h2>
            <p class="mb-0" style="font-size:0.85rem; color:#999">
                Bienvenido, <strong><?php echo htmlspecialchars($_SESSION['usuario_nombre']); ?></strong>
                &nbsp;·&nbsp; <?php echo date('d/m/Y'); ?>
            </p>
        </div>
        <?php if ($_SESSION['tipo_usuario'] == 'admin'): ?>
        <a href="prestamos/registrar.php" class="btn btn-custom text-white btn-sm">
            <i class="fas fa-plus me-1"></i> Nuevo préstamo
        </a>
        <?php endif; ?>
    </div>

    <!-- BANNER CURSO (solo estudiantes) -->
    <?php if ($_SESSION['tipo_usuario'] == 'estudiante' && !empty($curso_actual)): ?>
    <div class="curso-banner mb-4">
        <i class="fas fa-chalkboard-teacher"></i>
        <div>
            <div style="font-size:0.78rem; opacity:0.8; text-transform:uppercase; letter-spacing:0.8px; margin-bottom:2px">Mi curso</div>
            <div class="curso-num"><?php echo htmlspecialchars($curso_actual); ?></div>
            <div class="curso-sub">Secundaria Comunitaria Productiva &mdash; U.E. San Francisco Sur</div>
        </div>
    </div>
    <?php endif; ?>

    <!-- TARJETAS -->
    <div class="row g-3 mb-4">
        <div class="col-6 col-md-3">
            <div class="stat-card card-blue">
                <i class="fas fa-book stat-icon"></i>
                <div class="stat-val"><?php echo $totalLibros; ?></div>
                <div class="stat-lbl">Total Libros</div>
                <div class="stat-sub">
                    <i class="fas fa-check-circle"></i>
                    <?php echo $librosDisponibles; ?> disponibles
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card card-green">
                <i class="fas fa-hand-holding-heart stat-icon"></i>
                <div class="stat-val"><?php echo $prestamosActivos; ?></div>
                <div class="stat-lbl">Préstamos Activos</div>
                <div class="stat-sub">
                    <i class="fas fa-calendar-day"></i>
                    <?php echo $prestamosHoy; ?> hoy
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card card-red">
                <i class="fas fa-exclamation-triangle stat-icon"></i>
                <div class="stat-val"><?php echo $prestamosVencidos; ?></div>
                <div class="stat-lbl">Vencidos</div>
                <div class="stat-sub">
                    <i class="fas fa-<?php echo $prestamosVencidos > 0 ? 'times-circle' : 'check-circle'; ?>"></i>
                    <?php echo $prestamosVencidos > 0 ? 'Requieren atención' : 'Todo al día'; ?>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card card-amber">
                <i class="fas fa-users stat-icon"></i>
                <div class="stat-val"><?php echo $totalUsuarios; ?></div>
                <div class="stat-lbl">Estudiantes</div>
                <div class="stat-sub">
                    <i class="fas fa-user-check"></i>
                    Registrados
                </div>
            </div>
        </div>
    </div>

    <!-- GRÁFICO + POPULARES -->
    <div class="row g-3 mb-4">
        <div class="col-md-8">
            <div class="card h-100">
                <div class="card-header d-flex align-items-center gap-2">
                    <i class="fas fa-chart-bar" style="color:#667eea"></i>
                    <strong style="font-size:0.88rem">Préstamos por mes — <?php echo date('Y'); ?></strong>
                </div>
                <div class="card-body">
                    <?php if (empty($meses)): ?>
                        <div class="text-center py-5" style="color:#bbb">
                            <i class="fas fa-chart-bar fa-3x mb-3 d-block" style="opacity:0.2"></i>
                            <p class="mb-3" style="font-size:0.9rem">Sin préstamos registrados este año.</p>
                            <?php if ($_SESSION['tipo_usuario'] == 'admin'): ?>
                            <a href="prestamos/registrar.php" class="btn btn-custom text-white btn-sm">
                                <i class="fas fa-plus me-1"></i>Registrar primer préstamo
                            </a>
                            <?php endif; ?>
                        </div>
                    <?php else: ?>
                        <div style="position:relative; width:100%; height:220px">
                            <canvas id="chartMes"></canvas>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-header d-flex align-items-center gap-2">
                    <i class="fas fa-trophy" style="color:#854F0B"></i>
                    <strong style="font-size:0.88rem">Libros más prestados</strong>
                </div>
                <div class="card-body">
                    <?php if (empty($titulosTop) || max($totalesTop) == 0): ?>
                        <div class="text-center py-4" style="color:#bbb">
                            <i class="fas fa-trophy fa-2x mb-2 d-block" style="opacity:0.2"></i>
                            <p style="font-size:0.85rem">Sin datos aún.</p>
                        </div>
                    <?php else: ?>
                        <div style="display:flex; flex-direction:column; gap:14px">
                            <?php foreach ($titulosTop as $i => $titulo):
                                $pct = $maxTop > 0 ? round(($totalesTop[$i] / $maxTop) * 100) : 0;
                            ?>
                            <div>
                                <div class="d-flex justify-content-between">
                                    <span class="bar-name" title="<?php echo htmlspecialchars($titulo); ?>">
                                        <?php echo htmlspecialchars($titulo); ?>
                                    </span>
                                    <span style="font-size:0.8rem; color:#999; font-weight:700"><?php echo $totalesTop[$i]; ?></span>
                                </div>
                                <div class="bar-bg">
                                    <div class="bar-fill" style="width:<?php echo $pct; ?>%"></div>
                                </div>
                            </div>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>

    <!-- TABLA RECIENTES -->
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-2">
                <i class="fas fa-clock" style="color:#667eea"></i>
                <strong style="font-size:0.88rem">Préstamos recientes</strong>
            </div>
            <a href="prestamos/historial.php" style="font-size:0.82rem; color:#667eea">
                Ver todos <i class="fas fa-arrow-right ms-1"></i>
            </a>
        </div>
        <div class="card-body p-0">
            <?php if ($recientes && $recientes->num_rows > 0): ?>
            <div class="table-responsive">
                <table class="table table-clean mb-0">
                    <thead>
                        <tr>
                            <th>Código</th>
                            <th>Libro</th>
                            <th>Estudiante</th>
                            <th>Fecha límite</th>
                            <th>Estado</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php while ($r = $recientes->fetch_assoc()):
                            $pills   = ['prestado'=>'pill-amber','devuelto'=>'pill-green','vencido'=>'pill-red','extraviado'=>'pill-gray'];
                            $pill    = $pills[$r['estado']] ?? 'pill-gray';
                            $vencido = ($r['estado'] == 'prestado' && strtotime($r['fecha_limite']) < time());
                        ?>
                        <tr>
                            <td style="font-family:monospace; font-size:0.8rem; color:#999">
                                <?php echo htmlspecialchars($r['codigo_prestamo']); ?>
                            </td>
                            <td style="font-weight:500; color:#333">
                                <?php echo htmlspecialchars(substr($r['titulo'], 0, 35)) . (strlen($r['titulo']) > 35 ? '…' : ''); ?>
                            </td>
                            <td><?php echo htmlspecialchars($r['nombre'] . ' ' . $r['apellido']); ?></td>
                            <td style="<?php echo $vencido ? 'color:#A32D2D; font-weight:600' : ''; ?>">
                                <?php echo date('d/m/Y', strtotime($r['fecha_limite'])); ?>
                                <?php if ($vencido): ?><i class="fas fa-exclamation-circle ms-1" style="font-size:11px"></i><?php endif; ?>
                            </td>
                            <td>
                                <span class="pill <?php echo $vencido ? 'pill-red' : $pill; ?>">
                                    <?php echo $vencido ? 'Vencido' : ucfirst($r['estado']); ?>
                                </span>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            </div>
            <?php else: ?>
                <div class="text-center py-5" style="color:#bbb">
                    <i class="fas fa-inbox fa-3x mb-3 d-block" style="opacity:0.2"></i>
                    <p class="mb-3" style="font-size:0.9rem">No hay préstamos registrados.</p>
                    <?php if ($_SESSION['tipo_usuario'] == 'admin'): ?>
                    <a href="prestamos/registrar.php" class="btn btn-custom text-white btn-sm">
                        <i class="fas fa-plus me-1"></i>Registrar préstamo
                    </a>
                    <?php endif; ?>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php if (!empty($meses)): ?>
<script>
new Chart(document.getElementById('chartMes').getContext('2d'), {
    type: 'bar',
    data: {
        labels: <?php echo json_encode($meses); ?>,
        datasets: [{
            label: 'Préstamos',
            data: <?php echo json_encode($totalesMes); ?>,
            backgroundColor: 'rgba(102,126,234,0.2)',
            borderColor: 'rgba(102,126,234,1)',
            borderWidth: 2,
            borderRadius: 6,
            borderSkipped: false
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: { legend: { display: false } },
        scales: {
            y: { beginAtZero: true, ticks: { stepSize: 1, color: '#aaa', font: { size: 11 } }, grid: { color: 'rgba(0,0,0,0.04)' } },
            x: { ticks: { color: '#aaa', font: { size: 11 } }, grid: { display: false } }
        }
    }
});
</script>
<?php endif; ?>

<?php
$conexion->close();
include 'includes/footer.php';
?>
