<?php
require_once '../config/database.php';
verificarAdmin();

$conexion = conectarDB();

// ── ESTADÍSTICAS GENERALES ────────────────────────────
$totalLibros       = $conexion->query("SELECT COALESCE(SUM(stock),0) as t FROM libros")->fetch_assoc()['t'];
$totalCopias       = $conexion->query("SELECT COALESCE(SUM(stock),0) as t FROM libros")->fetch_assoc()['t'];
$copiasPrestadas   = $conexion->query("SELECT COALESCE(SUM(stock - disponible),0) as t FROM libros")->fetch_assoc()['t'];
$totalUsuarios     = $conexion->query("SELECT COUNT(*) as t FROM usuarios WHERE tipo_usuario = 'estudiante'")->fetch_assoc()['t'];
$totalPrestamos    = $conexion->query("SELECT COUNT(*) as t FROM prestamos")->fetch_assoc()['t'];
$prestamosActivos  = $conexion->query("SELECT COUNT(*) as t FROM prestamos WHERE estado = 'prestado'")->fetch_assoc()['t'];
$prestamosVencidos = $conexion->query("SELECT COUNT(*) as t FROM prestamos WHERE estado = 'vencido'")->fetch_assoc()['t'];
$prestamosHoy      = $conexion->query("SELECT COUNT(*) as t FROM prestamos WHERE fecha_prestamo = CURDATE()")->fetch_assoc()['t'];
$librosDisponibles = $conexion->query("SELECT COALESCE(SUM(disponible),0) as t FROM libros")->fetch_assoc()['t'];
$librosPrestados   = $conexion->query("SELECT COALESCE(SUM(stock - disponible),0) as t FROM libros")->fetch_assoc()['t'];

// ── PRÉSTAMOS POR MES (año actual) ───────────────────
$porMes = $conexion->query("
    SELECT MONTH(fecha_prestamo) as num, MONTHNAME(fecha_prestamo) as mes, COUNT(*) as total
    FROM prestamos
    WHERE YEAR(fecha_prestamo) = YEAR(CURDATE())
    GROUP BY MONTH(fecha_prestamo), MONTHNAME(fecha_prestamo)
    ORDER BY MONTH(fecha_prestamo)
");
$mesesES = ['January'=>'Enero','February'=>'Febrero','March'=>'Marzo','April'=>'Abril',
            'May'=>'Mayo','June'=>'Junio','July'=>'Julio','August'=>'Agosto',
            'September'=>'Septiembre','October'=>'Octubre','November'=>'Noviembre','December'=>'Diciembre'];
$meses = []; $totalesMes = [];
while ($r = $porMes->fetch_assoc()) {
    $meses[]      = $mesesES[$r['mes']] ?? $r['mes'];
    $totalesMes[] = (int)$r['total'];
}

// ── LIBROS MÁS PRESTADOS ─────────────────────────────
$masPopulares = $conexion->query("
    SELECT l.titulo, l.autor, COUNT(p.id) as total
    FROM libros l
    LEFT JOIN prestamos p ON l.id = p.id_libro
    GROUP BY l.id, l.titulo, l.autor
    ORDER BY total DESC
    LIMIT 8
");
$titulosTop = []; $totalesTop = [];
$masPopularesData = [];
while ($r = $masPopulares->fetch_assoc()) {
    $titulosTop[]      = substr($r['titulo'], 0, 25) . (strlen($r['titulo']) > 25 ? '...' : '');
    $totalesTop[]      = (int)$r['total'];
    $masPopularesData[] = $r;
}

// ── PRÉSTAMOS POR ESTADO ──────────────────────────────
$porEstado = $conexion->query("
    SELECT estado, COUNT(*) as total FROM prestamos GROUP BY estado
");
$estadoLabels = []; $estadoTotales = [];
while ($r = $porEstado->fetch_assoc()) {
    $estadoLabels[]  = ucfirst($r['estado']);
    $estadoTotales[] = (int)$r['total'];
}

// ── PRÉSTAMOS VENCIDOS PENDIENTES ────────────────────
$vencidos = $conexion->query("
    SELECT p.codigo_prestamo, l.titulo, u.nombre, u.apellido, u.correo,
           p.fecha_limite,
           DATEDIFF(CURDATE(), p.fecha_limite) as dias_vencido
    FROM prestamos p
    JOIN libros l ON p.id_libro = l.id
    JOIN usuarios u ON p.id_usuario = u.id
    WHERE p.estado = 'prestado' AND p.fecha_limite < CURDATE()
    ORDER BY dias_vencido DESC
");

// ── ACTIVIDAD RECIENTE ────────────────────────────────
$recientes = $conexion->query("
    SELECT p.codigo_prestamo, p.estado, p.fecha_prestamo, p.fecha_devolucion,
           l.titulo, u.nombre, u.apellido
    FROM prestamos p
    JOIN libros l ON p.id_libro = l.id
    JOIN usuarios u ON p.id_usuario = u.id
    ORDER BY p.id DESC
    LIMIT 10
");

include '../includes/header.php';
?>

<div class="container-fluid">

    <!-- TÍTULO -->
    <div class="row mb-4">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="mb-1"><i class="fas fa-chart-bar me-2 text-primary"></i>Reportes y Estadísticas</h2>
                <p class="text-muted mb-0">Resumen general del sistema — <?php echo date('d/m/Y'); ?></p>
            </div>
            <button onclick="window.print()" class="btn btn-outline-secondary">
                <i class="fas fa-print me-2"></i>Imprimir
            </button>
        </div>
    </div>

    <!-- TARJETAS RESUMEN -->
    <div class="row mb-4">
        <div class="col-md-2 col-sm-4 mb-3">
            <div class="card card-stats bg-primary text-white h-100">
                <div class="card-body text-center">
                    <i class="fas fa-book fa-2x mb-2 opacity-75"></i>
                    <h2 class="fw-bold mb-0"><?php echo $totalLibros; ?></h2>
                    <small class="opacity-75">Libros</small>
                    <div class="mt-1" style="font-size:0.75rem; opacity:0.8">
                        <?php echo $totalCopias; ?> copias totales
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-sm-4 mb-3">
            <div class="card card-stats bg-success text-white h-100">
                <div class="card-body text-center">
                    <i class="fas fa-check-circle fa-2x mb-2 opacity-75"></i>
                    <h2 class="fw-bold mb-0"><?php echo $librosDisponibles; ?></h2>
                    <small class="opacity-75">Disponibles</small>
                    <div class="mt-1" style="font-size:0.75rem; opacity:0.8">
                        <?php echo $copiasPrestadas; ?> prestadas
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-sm-4 mb-3">
            <div class="card card-stats bg-warning text-white h-100">
                <div class="card-body text-center">
                    <i class="fas fa-hand-holding-heart fa-2x mb-2 opacity-75"></i>
                    <h2 class="fw-bold mb-0"><?php echo $prestamosActivos; ?></h2>
                    <small class="opacity-75">Préstamos Activos</small>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-sm-4 mb-3">
            <div class="card card-stats bg-danger text-white h-100">
                <div class="card-body text-center">
                    <i class="fas fa-exclamation-triangle fa-2x mb-2 opacity-75"></i>
                    <h2 class="fw-bold mb-0"><?php echo $prestamosVencidos; ?></h2>
                    <small class="opacity-75">Vencidos</small>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-sm-4 mb-3">
            <div class="card card-stats bg-info text-white h-100">
                <div class="card-body text-center">
                    <i class="fas fa-users fa-2x mb-2 opacity-75"></i>
                    <h2 class="fw-bold mb-0"><?php echo $totalUsuarios; ?></h2>
                    <small class="opacity-75">Estudiantes</small>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-sm-4 mb-3">
            <div class="card card-stats bg-dark text-white h-100">
                <div class="card-body text-center">
                    <i class="fas fa-history fa-2x mb-2 opacity-75"></i>
                    <h2 class="fw-bold mb-0"><?php echo $totalPrestamos; ?></h2>
                    <small class="opacity-75">Total Préstamos</small>
                </div>
            </div>
        </div>
    </div>

    <!-- GRÁFICOS -->
    <div class="row mb-4">
        <!-- Préstamos por mes -->
        <div class="col-md-8 mb-4">
            <div class="card h-100">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-chart-line me-2 text-primary"></i>Préstamos por Mes (<?php echo date('Y'); ?>)</h5>
                </div>
                <div class="card-body">
                    <?php if (empty($meses)): ?>
                        <div class="text-center py-5 text-muted">
                            <i class="fas fa-chart-line fa-3x mb-3 opacity-25"></i>
                            <p>No hay préstamos registrados este año.</p>
                        </div>
                    <?php else: ?>
                        <canvas id="chartMes" height="100"></canvas>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <!-- Préstamos por estado -->
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-chart-pie me-2 text-primary"></i>Por Estado</h5>
                </div>
                <div class="card-body d-flex align-items-center justify-content-center">
                    <?php if (empty($estadoLabels)): ?>
                        <div class="text-center text-muted">
                            <i class="fas fa-chart-pie fa-3x mb-3 opacity-25"></i>
                            <p>Sin datos aún.</p>
                        </div>
                    <?php else: ?>
                        <canvas id="chartEstado" height="200"></canvas>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>

    <!-- LIBROS MÁS PRESTADOS -->
    <div class="row mb-4">
        <div class="col-md-6 mb-4">
            <div class="card h-100">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-trophy me-2 text-warning"></i>Libros Más Prestados</h5>
                </div>
                <div class="card-body">
                    <?php if (empty($masPopularesData)): ?>
                        <div class="text-center py-4 text-muted">
                            <i class="fas fa-trophy fa-3x mb-3 opacity-25"></i>
                            <p>Sin datos aún.</p>
                        </div>
                    <?php else: ?>
                        <canvas id="chartLibros" height="200"></canvas>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <!-- Préstamos vencidos -->
        <div class="col-md-6 mb-4">
            <div class="card h-100">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0"><i class="fas fa-exclamation-triangle me-2 text-danger"></i>Préstamos Vencidos</h5>
                    <span class="badge bg-danger"><?php echo $vencidos->num_rows; ?></span>
                </div>
                <div class="card-body p-0">
                    <?php if ($vencidos->num_rows > 0): ?>
                    <div class="table-responsive">
                        <table class="table table-sm table-hover mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th class="ps-3">Libro</th>
                                    <th>Estudiante</th>
                                    <th>Días vencido</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php while ($v = $vencidos->fetch_assoc()): ?>
                                <tr class="table-danger">
                                    <td class="ps-3">
                                        <small><?php echo htmlspecialchars(substr($v['titulo'], 0, 30)); ?></small>
                                    </td>
                                    <td>
                                        <small><?php echo htmlspecialchars($v['nombre'] . ' ' . $v['apellido']); ?></small>
                                    </td>
                                    <td>
                                        <span class="badge bg-danger"><?php echo $v['dias_vencido']; ?> días</span>
                                    </td>
                                </tr>
                                <?php endwhile; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php else: ?>
                        <div class="text-center py-5 text-muted">
                            <i class="fas fa-check-circle fa-3x mb-3 opacity-25 text-success"></i>
                            <p class="mb-0">No hay préstamos vencidos.</p>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>

    <!-- ACTIVIDAD RECIENTE -->
    <div class="card">
        <div class="card-header">
            <h5 class="mb-0"><i class="fas fa-clock me-2 text-primary"></i>Actividad Reciente</h5>
        </div>
        <div class="card-body">
            <?php if ($recientes->num_rows > 0): ?>
            <div class="table-responsive">
                <table class="table table-hover datatable">
                    <thead class="table-light">
                        <tr>
                            <th>Código</th>
                            <th>Libro</th>
                            <th>Estudiante</th>
                            <th>Fecha Préstamo</th>
                            <th>Devolución</th>
                            <th>Estado</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php while ($r = $recientes->fetch_assoc()):
                            $badges = ['prestado'=>'warning','devuelto'=>'success','vencido'=>'danger','extraviado'=>'dark'];
                            $color  = $badges[$r['estado']] ?? 'secondary';
                        ?>
                        <tr>
                            <td><code><?php echo htmlspecialchars($r['codigo_prestamo']); ?></code></td>
                            <td><?php echo htmlspecialchars($r['titulo']); ?></td>
                            <td><?php echo htmlspecialchars($r['nombre'] . ' ' . $r['apellido']); ?></td>
                            <td><?php echo date('d/m/Y', strtotime($r['fecha_prestamo'])); ?></td>
                            <td><?php echo $r['fecha_devolucion'] ? date('d/m/Y', strtotime($r['fecha_devolucion'])) : '<span class="text-muted">—</span>'; ?></td>
                            <td><span class="badge bg-<?php echo $color; ?>"><?php echo ucfirst($r['estado']); ?></span></td>
                        </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            </div>
            <?php else: ?>
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-inbox fa-3x mb-3 opacity-25"></i>
                    <p>No hay actividad registrada aún.</p>
                </div>
            <?php endif; ?>
        </div>
    </div>

</div>

<!-- GRÁFICOS -->
<?php if (!empty($meses)): ?>
<script>
// Préstamos por mes
new Chart(document.getElementById('chartMes').getContext('2d'), {
    type: 'bar',
    data: {
        labels: <?php echo json_encode($meses); ?>,
        datasets: [{
            label: 'Préstamos',
            data: <?php echo json_encode($totalesMes); ?>,
            backgroundColor: 'rgba(102,126,234,0.7)',
            borderColor: 'rgba(102,126,234,1)',
            borderWidth: 2,
            borderRadius: 6
        }]
    },
    options: {
        responsive: true,
        plugins: { legend: { display: false } },
        scales: { y: { beginAtZero: true, ticks: { stepSize: 1 } } }
    }
});
</script>
<?php endif; ?>

<?php if (!empty($estadoLabels)): ?>
<script>
// Por estado
new Chart(document.getElementById('chartEstado').getContext('2d'), {
    type: 'doughnut',
    data: {
        labels: <?php echo json_encode($estadoLabels); ?>,
        datasets: [{
            data: <?php echo json_encode($estadoTotales); ?>,
            backgroundColor: ['#ffc107','#28a745','#dc3545','#343a40'],
            borderWidth: 2
        }]
    },
    options: {
        responsive: true,
        plugins: { legend: { position: 'bottom' } }
    }
});
</script>
<?php endif; ?>

<?php if (!empty($titulosTop)): ?>
<script>
// Libros más prestados
new Chart(document.getElementById('chartLibros').getContext('2d'), {
    type: 'horizontalBar',
    data: {
        labels: <?php echo json_encode($titulosTop); ?>,
        datasets: [{
            label: 'Préstamos',
            data: <?php echo json_encode($totalesTop); ?>,
            backgroundColor: 'rgba(118,75,162,0.7)',
            borderColor: 'rgba(118,75,162,1)',
            borderWidth: 2,
            borderRadius: 4
        }]
    },
    options: {
        responsive: true,
        plugins: { legend: { display: false } },
        scales: { x: { beginAtZero: true, ticks: { stepSize: 1 } } }
    }
});
</script>
<?php endif; ?>

<style>
@media print {
    #sidebar, .navbar-custom, .btn { display: none !important; }
    #content { margin-left: 0 !important; width: 100% !important; }
    .card { box-shadow: none !important; border: 1px solid #ddd !important; }
}
</style>

<?php
$conexion->close();
include '../includes/footer.php';
?>
