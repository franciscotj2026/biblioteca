<?php
if (!isset($_SESSION)) {
    session_start();
}
if (!isset($_SESSION['usuario_id'])) {
    header("Location: login.php");
    exit();
}

// ── CONTAR VENCIDOS (visible para admin) ──────────────
$_vencidos = 0;
if (isset($_SESSION['tipo_usuario']) && $_SESSION['tipo_usuario'] == 'admin') {
    $_conn_hdr = new mysqli('localhost', 'root', '', 'biblioteca');
    if (!$_conn_hdr->connect_error) {
        $_conn_hdr->set_charset("utf8mb4");
        $uid = intval($_SESSION['usuario_id']);
        $res = $_conn_hdr->query("
            SELECT COUNT(*) as t FROM prestamos
            WHERE estado = 'prestado' AND fecha_limite < CURDATE()
        ");
        if ($res) $_vencidos = (int)$res->fetch_assoc()['t'];
        $_conn_hdr->close();
    }
} else {
    // Estudiante: solo sus préstamos vencidos
    $_conn_hdr = new mysqli('localhost', 'root', '', 'biblioteca');
    if (!$_conn_hdr->connect_error) {
        $_conn_hdr->set_charset("utf8mb4");
        $uid = intval($_SESSION['usuario_id']);
        $res = $_conn_hdr->query("
            SELECT COUNT(*) as t FROM prestamos
            WHERE estado = 'prestado' AND fecha_limite < CURDATE() AND id_usuario = $uid
        ");
        if ($res) $_vencidos = (int)$res->fetch_assoc()['t'];
        $_conn_hdr->close();
    }
}

// Helper de ruta relativa
$_enSub = str_contains($_SERVER['PHP_SELF'], '/libros/')
       || str_contains($_SERVER['PHP_SELF'], '/prestamos/')
       || str_contains($_SERVER['PHP_SELF'], '/usuarios/')
       || str_contains($_SERVER['PHP_SELF'], '/reportes/');
$_base = $_enSub ? '../' : '';
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema Biblioteca - San Francisco Sur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.11.5/css/dataTables.bootstrap5.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; }
        .wrapper { display: flex; width: 100%; }

        /* ── SIDEBAR ── */
        #sidebar {
            width: 280px; position: fixed; top: 0; left: 0;
            height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white; transition: all 0.3s; z-index: 1000; overflow-y: auto;
        }
        #sidebar .sidebar-header { padding: 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        #sidebar .sidebar-header h3 { font-size: 1.1rem; margin-top: 10px; }
        #sidebar ul.components { padding: 20px 0; list-style: none; }
        #sidebar ul li a {
            padding: 12px 20px; display: flex; align-items: center; justify-content: space-between;
            color: white; text-decoration: none; transition: all 0.3s; border-left: 3px solid transparent;
        }
        #sidebar ul li a .nav-left { display: flex; align-items: center; gap: 10px; }
        #sidebar ul li a:hover { background: rgba(255,255,255,0.15); padding-left: 30px; border-left: 3px solid white; }
        #sidebar ul li.active > a { background: rgba(255,255,255,0.25); border-left: 3px solid white; font-weight: 600; }
        #sidebar ul li a i.nav-icon { width: 20px; text-align: center; }
        .sidebar-divider { border-top: 1px solid rgba(255,255,255,0.15); margin: 10px 20px; }
        .sidebar-label { padding: 8px 20px 4px; font-size: 0.7rem; text-transform: uppercase; letter-spacing: 1px; opacity: 0.6; }

        /* Badge de notificación */
        .badge-vencido {
            background: #ff4757;
            color: white;
            border-radius: 20px;
            font-size: 0.68rem;
            font-weight: 700;
            padding: 2px 7px;
            animation: pulsar 1.5s infinite;
            flex-shrink: 0;
        }
        @keyframes pulsar {
            0%, 100% { opacity: 1; transform: scale(1); }
            50%       { opacity: 0.75; transform: scale(1.1); }
        }

        /* Alerta de vencidos en navbar */
        .alerta-vencidos {
            background: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 8px 16px;
            font-size: 0.82rem;
            color: #856404;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .alerta-vencidos a { color: #854f0b; font-weight: 600; text-decoration: underline; }

        /* ── CONTENIDO ── */
        #content { width: calc(100% - 280px); margin-left: 280px; transition: all 0.3s; min-height: 100vh; }
        .navbar-custom { background: white; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 12px 20px; position: sticky; top: 0; z-index: 999; }
        .card-stats { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); transition: transform 0.3s; }
        .card-stats:hover { transform: translateY(-5px); }
        .card { border: none; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.06); }
        .card-header { background: white; border-bottom: 1px solid #eee; border-radius: 12px 12px 0 0 !important; padding: 15px 20px; }
        .btn-custom { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; color: white; }
        .btn-custom:hover { color: white; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102,126,234,0.4); }
        .content-wrapper { padding: 25px; }
        @media (max-width: 768px) {
            #sidebar { margin-left: -280px; }
            #sidebar.active { margin-left: 0; }
            #content { width: 100%; margin-left: 0; }
            #content.active { margin-left: 280px; }
        }
    </style>
</head>
<body>
<div class="wrapper">

    <nav id="sidebar">
        <div class="sidebar-header">
            <img src="<?php echo $_base; ?>assets/img/logo1.png" 
         alt="Logo" 
         style="width: 80px; height: 80px; object-fit: contain; border-radius: 10px;">
            <h3>Biblioteca<br>San Francisco Sur</h3>
            <small class="opacity-75">Sistema de Préstamos</small>
            <?php if ($_vencidos > 0): ?>
            <div class="mt-2" style="background:rgba(255,71,87,0.25); border-radius:8px; padding:6px 10px; font-size:0.78rem">
                <i class="fas fa-exclamation-triangle me-1"></i>
                <?php echo $_vencidos; ?> préstamo<?php echo $_vencidos > 1 ? 's' : ''; ?> vencido<?php echo $_vencidos > 1 ? 's' : ''; ?>
            </div>
            <?php endif; ?>
        </div>

        <ul class="components">
            <li class="<?php echo basename($_SERVER['PHP_SELF']) == 'dashboard.php' ? 'active' : ''; ?>">
                <a href="<?php echo $_base; ?>dashboard.php">
                    <span class="nav-left"><i class="fas fa-tachometer-alt nav-icon"></i> Dashboard</span>
                </a>
            </li>

            <?php if ($_SESSION['tipo_usuario'] == 'admin'): ?>
            <div class="sidebar-divider"></div>
            <div class="sidebar-label">Gestión</div>

            <li class="<?php echo str_contains($_SERVER['PHP_SELF'], '/libros/') ? 'active' : ''; ?>">
                <a href="<?php echo $_base; ?>libros/index.php">
                    <span class="nav-left"><i class="fas fa-book nav-icon"></i> Libros</span>
                </a>
            </li>

            <li class="<?php echo str_contains($_SERVER['PHP_SELF'], '/usuarios/') ? 'active' : ''; ?>">
                <a href="<?php echo $_base; ?>usuarios/index.php">
                    <span class="nav-left"><i class="fas fa-users nav-icon"></i> Usuarios</span>
                </a>
            </li>
            <?php endif; ?>

            <div class="sidebar-divider"></div>
            <div class="sidebar-label">Catálogo</div>

            <li class="<?php echo basename($_SERVER['PHP_SELF']) == 'catalogo.php' ? 'active' : ''; ?>">
                <a href="<?php echo $_base; ?>catalogo.php">
                    <span class="nav-left"><i class="fas fa-search nav-icon"></i> Buscar Libros</span>
                </a>
            </li>

            <div class="sidebar-divider"></div>
            <div class="sidebar-label">Préstamos</div>

            <li class="<?php echo basename($_SERVER['PHP_SELF']) == 'index.php' && str_contains($_SERVER['PHP_SELF'], '/prestamos/') ? 'active' : ''; ?>">
                <a href="<?php echo $_base; ?>prestamos/index.php">
                    <span class="nav-left"><i class="fas fa-hand-holding-heart nav-icon"></i> Préstamos Activos</span>
                    <?php if ($_vencidos > 0): ?>
                        <span class="badge-vencido"><?php echo $_vencidos; ?></span>
                    <?php endif; ?>
                </a>
            </li>

            <li class="<?php echo basename($_SERVER['PHP_SELF']) == 'historial.php' ? 'active' : ''; ?>">
                <a href="<?php echo $_base; ?>prestamos/historial.php">
                    <span class="nav-left"><i class="fas fa-history nav-icon"></i> Historial</span>
                </a>
            </li>

            <?php if ($_SESSION['tipo_usuario'] == 'admin'): ?>
            <div class="sidebar-divider"></div>
            <div class="sidebar-label">Reportes</div>

            <li class="<?php echo str_contains($_SERVER['PHP_SELF'], '/reportes/') ? 'active' : ''; ?>">
                <a href="<?php echo $_base; ?>reportes/index.php">
                    <span class="nav-left"><i class="fas fa-chart-bar nav-icon"></i> Reportes</span>
                </a>
            </li>
            <?php endif; ?>

            <div class="sidebar-divider"></div>

            <li>
                <a href="<?php echo $_base; ?>logout.php" onclick="return confirm('¿Cerrar sesión?')">
                    <span class="nav-left"><i class="fas fa-sign-out-alt nav-icon"></i> Cerrar Sesión</span>
                </a>
            </li>
        </ul>
    </nav>

    <div id="content">
        <nav class="navbar-custom d-flex flex-column p-0">
            <div class="d-flex align-items-center justify-content-between w-100 px-3 py-2">
                <button type="button" id="sidebarCollapse" class="btn btn-light">
                    <i class="fas fa-bars"></i>
                </button>
                <div>
                    <i class="fas fa-user-circle text-primary me-1"></i>
                    <a href="<?php echo $_base; ?>perfil.php" style="text-decoration:none; color:inherit"><strong><?php echo htmlspecialchars($_SESSION['usuario_nombre']); ?></strong></a>
                    <span class="badge bg-<?php echo $_SESSION['tipo_usuario'] == 'admin' ? 'primary' : 'secondary'; ?> ms-2">
                        <?php echo ucfirst($_SESSION['tipo_usuario']); ?>
                    </span>
                </div>
            </div>
            <?php if ($_vencidos > 0): ?>
            <div class="alerta-vencidos w-100">
                <i class="fas fa-exclamation-triangle"></i>
                Hay <strong><?php echo $_vencidos; ?> préstamo<?php echo $_vencidos > 1 ? 's' : ''; ?> vencido<?php echo $_vencidos > 1 ? 's' : ''; ?></strong> sin devolver.
                <a href="<?php echo $_base; ?>prestamos/index.php">Ver ahora →</a>
            </div>
            <?php endif; ?>
        </nav>

        <div class="content-wrapper">
