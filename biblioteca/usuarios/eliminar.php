<?php
require_once '../config/database.php';
verificarAdmin();

$conexion = conectarDB();

$id = intval($_GET['id'] ?? 0);

if ($id <= 0) {
    header("Location: index.php");
    exit();
}

// No eliminar la propia cuenta
if ($id == $_SESSION['usuario_id']) {
    header("Location: index.php?error=self_delete");
    exit();
}

// Verificar que el usuario existe
$stmt = $conexion->prepare("SELECT id FROM usuarios WHERE id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$stmt->store_result();

if ($stmt->num_rows == 0) {
    header("Location: index.php?error=no_encontrado");
    exit();
}

// Verificar préstamos activos
$stmtCheck = $conexion->prepare("SELECT COUNT(*) as total FROM prestamos WHERE id_usuario = ? AND estado = 'prestado'");
$stmtCheck->bind_param("i", $id);
$stmtCheck->execute();
$check = $stmtCheck->get_result()->fetch_assoc();

if ($check['total'] > 0) {
    header("Location: index.php?error=tiene_prestamos");
    exit();
}

// Eliminar usuario
$stmtDel = $conexion->prepare("DELETE FROM usuarios WHERE id = ?");
$stmtDel->bind_param("i", $id);

if ($stmtDel->execute()) {
    header("Location: index.php?exito=eliminado");
} else {
    header("Location: index.php?error=eliminar");
}

$conexion->close();
exit();
?>
