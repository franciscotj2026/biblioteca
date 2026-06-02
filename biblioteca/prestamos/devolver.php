<?php
require_once '../config/database.php';
verificarSesion();

$conexion = conectarDB();

$id = intval($_GET['id'] ?? 0);

if ($id <= 0) {
    header("Location: index.php");
    exit();
}

// Obtener préstamo con consulta preparada
$stmt = $conexion->prepare("SELECT * FROM prestamos WHERE id = ? AND estado = 'prestado'");
$stmt->bind_param("i", $id);
$stmt->execute();
$resultado = $stmt->get_result();
$prestamo  = $resultado->fetch_assoc();

if (!$prestamo) {
    $_SESSION['mensaje']      = 'Préstamo no encontrado o ya fue devuelto.';
    $_SESSION['mensaje_tipo'] = 'warning';
    header("Location: index.php");
    exit();
}

// Determinar estado: vencido o devuelto
$estado_final = (strtotime($prestamo['fecha_limite']) < strtotime('today')) ? 'vencido' : 'devuelto';

// Registrar devolución
$stmtUpd = $conexion->prepare("
    UPDATE prestamos
    SET fecha_devolucion = CURDATE(), estado = ?
    WHERE id = ?
");
$stmtUpd->bind_param("si", $estado_final, $id);

if ($stmtUpd->execute()) {
    // Devolver disponibilidad al libro
    $stmtLibro = $conexion->prepare("UPDATE libros SET disponible = disponible + 1 WHERE id = ?");
    $stmtLibro->bind_param("i", $prestamo['id_libro']);
    $stmtLibro->execute();

    $msg = $estado_final == 'vencido'
        ? 'Devolución registrada. El préstamo estaba vencido.'
        : 'Devolución registrada exitosamente.';

    $_SESSION['mensaje']      = $msg;
    $_SESSION['mensaje_tipo'] = $estado_final == 'vencido' ? 'warning' : 'success';
} else {
    $_SESSION['mensaje']      = 'Error al registrar la devolución.';
    $_SESSION['mensaje_tipo'] = 'danger';
}

$conexion->close();
header("Location: index.php");
exit();
?>
