<?php
// config/database.php
date_default_timezone_set('America/La_Paz'); // Bolivia UTC-4

define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'biblioteca');

// Iniciar sesión (solo una vez)
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

// ─── CONEXIÓN ────────────────────────────────────────────────
function conectarDB() {
    $conexion = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);

    if ($conexion->connect_error) {
        die("Error de conexión: " . $conexion->connect_error);
    }

    $conexion->set_charset("utf8mb4");
    return $conexion;
}

// ─── SEGURIDAD DE SESIÓN ─────────────────────────────────────
function verificarSesion() {
    if (!isset($_SESSION['usuario_id'])) {
        header("Location: ../login.php");
        exit();
    }
}

function verificarAdmin() {
    verificarSesion();
    if ($_SESSION['tipo_usuario'] !== 'admin') {
        header("Location: ../dashboard.php");
        exit();
    }
}

// ─── USUARIO ACTUAL (con consulta preparada) ──────────────────
function obtenerUsuarioActual($conexion) {
    $id = (int) $_SESSION['usuario_id'];
    $stmt = $conexion->prepare("SELECT * FROM usuarios WHERE id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $resultado = $stmt->get_result();
    return $resultado->fetch_assoc();
}
?>
