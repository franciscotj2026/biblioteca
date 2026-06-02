<?php
require_once '../config/database.php';
verificarAdmin();

$conexion = conectarDB();

$id = intval($_GET['id'] ?? 0);

if ($id <= 0) {
    header("Location: index.php");
    exit();
}

// Verificar que el libro existe
$stmt = $conexion->prepare("SELECT id, titulo FROM libros WHERE id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$resultado = $stmt->get_result();
$libro = $resultado->fetch_assoc();

if (!$libro) {
    header("Location: index.php?error=no_encontrado");
    exit();
}

// Verificar si tiene préstamos activos (estado = 'prestado')
$stmtCheck = $conexion->prepare("SELECT COUNT(*) as total FROM prestamos WHERE id_libro = ? AND estado = 'prestado'");
$stmtCheck->bind_param("i", $id);
$stmtCheck->execute();
$check = $stmtCheck->get_result()->fetch_assoc();

if ($check['total'] > 0) {
    // Tiene préstamos activos — no se puede eliminar
    header("Location: index.php?error=tiene_prestamos");
    exit();
}

// Eliminar el libro (los préstamos históricos se mantienen por ON DELETE CASCADE)
$stmtDel = $conexion->prepare("DELETE FROM libros WHERE id = ?");
$stmtDel->bind_param("i", $id);

if ($stmtDel->execute()) {
    header("Location: index.php?exito=eliminado");
} else {
    header("Location: index.php?error=eliminar");
}

$conexion->close();
exit();
?>
