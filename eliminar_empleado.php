<?php
require_once "conexion.php";
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

$conexion = new Conexion();

// Eliminar empleado si se envía formulario
if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST["id_empleado"])) {
    $id = $_POST["id_empleado"];

    $sql = "DELETE FROM empleado WHERE id_empleado = ?";
    $stmt = $conexion->prepare($sql);
    $stmt->execute([$id]);

    header("Location: eliminar_empleado.php");
    exit();
}

// Obtener empleados
$sql = "SELECT id_empleado, Nombre, Apellido, Area FROM empleado";
$stmt = $conexion->prepare($sql);
$stmt->execute();
$empleados = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Eliminar empleados</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css"> 
</head>
<body class="bg-light">
<div class="container pt-0 pb-0">

    <div class="mb-3 mt-0 ">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
            <img src="img/LOGO-AGENCIA.png" alt="Logo" style="height: 200px; margin-left: -20px; margin-top: -20px;">
            <a href="index.php" class="btn btn-secondary">Volver al inicio</a>
        </div>
        <h2 class="fw-bold mb-0" style="margin-top: -20px;">Eliminar empleados</h2>
    </div>

    <!-- Tabla con bordes redondeados -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle text-center rounded-4 overflow-hidden shadow-sm">
            <thead class="table-danger">
                <tr>
                    <th>Nombre</th>
                    <th>Apellido</th>
                    <th>Área</th>
                    <th>Eliminar</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($empleados as $empleado): ?>
                <tr>
                    <td><?= htmlspecialchars($empleado["Nombre"]) ?></td>
                    <td><?= htmlspecialchars($empleado["Apellido"]) ?></td>
                    <td><?= htmlspecialchars($empleado["Area"]) ?></td>
                    <td>
                        <form method="POST" onsubmit="return confirm('¿Seguro que deseas eliminar este empleado?');">
                            <input type="hidden" name="id_empleado" value="<?= $empleado["id_empleado"] ?>">
                            <button type="submit" class="btn btn-sm btn-outline-danger">
                                <i class="bi bi-trash"></i> Eliminar
                            </button>
                        </form>
                    </td>
                </tr>
                <?php endforeach ?>
            </tbody>
        </table>
    </div>

    <div class="text-end text-muted mt-2">Total de empleados: <?= count($empleados) ?></div>
</div>
</body>
</html>
