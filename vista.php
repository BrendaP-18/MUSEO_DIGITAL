<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: index.php");
    exit();
}

require_once "conexion.php";
$conexion = new Conexion();

// Consulta de equipos
$sql = "SELECT 
            eq.id_equipo,
            eq.Equipo,
            eq.Descripcion,
            eq.IP,
            eq.MAC,
            eq.NInventario,
            emp.Nombre,
            emp.Apellido,
            emp.Area
        FROM equipo eq
        INNER JOIN empleado emp ON eq.id_empleado = emp.id_empleado";

$stmt = $conexion->prepare($sql);
$stmt->execute();
$equipos = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Consulta de áreas únicas
$sqlAreas = "SELECT DISTINCT Area FROM empleado ORDER BY Area";
$stmtAreas = $conexion->prepare($sqlAreas);
$stmtAreas->execute();
$areas = $stmtAreas->fetchAll(PDO::FETCH_COLUMN);
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Equipos Registrados</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>




<body class="bg-light">
<div class="container py-0">
    <!-- Fila con logo y controles en una sola fila (mb-3) -->
    <div class="mb-3 ">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
            <img src="img/LOGO-AGENCIA.png" alt="Logo" style="height: 200px; margin-left: -20px; margin-top: -20px;">
    
            <div class="d-flex flex-wrap gap-2 justify-content-end ms-auto">
                <input type="text" id="buscador" class="form-control" placeholder="Buscar equipos..." style="max-width: 150px;">
                <select id="filtro-area" class="form-select" style="max-width: 200px;">
                    <option value="">Todas las áreas</option>
                    <?php foreach ($areas as $area): ?>
                        <option value="<?= htmlspecialchars($area) ?>"><?= htmlspecialchars($area) ?></option>
                    <?php endforeach ?>
                </select>
                <a href="agregar.php" class="btn btn-agregar">Agregar nuevo</a>
                <a href="eliminar_empleado.php" class="btn btn-danger">Eliminar empleados</a>
                <a href="logout.php" class="btn btn-cerrar">Cerrar sesión</a>

            </div>
        </div>
        <h2 class="fw-bold mb-0" style="margin-top: -10px;">Equipos Registrados</h2>
    </div>



    <!-- Tabla -->
    <div class="table-responsive">
        <table class="table table-hover table-bordered align-middle text-center rounded-4 overflow-hidden shadow-sm">
            <thead class="table-warning">
                <tr>
                    <th>Equipo</th>
                    <th>Descripción</th>
                    <th>IP</th>
                    <th>MAC</th>
                    <th>Inventario</th>
                    <th>Empleado</th>
                    <th>Área</th>
                    <th>Operaciones</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($equipos as $fila): ?>
                <tr>
                    <td><?= htmlspecialchars($fila['Equipo']) ?></td>
                    <td><?= htmlspecialchars($fila['Descripcion']) ?></td>
                    <td><?= htmlspecialchars($fila['IP']) ?></td>
                    <td><?= htmlspecialchars($fila['MAC']) ?></td>
                    <td><?= htmlspecialchars($fila['NInventario']) ?></td>
                    <td><?= htmlspecialchars($fila['Nombre'] . " " . $fila['Apellido']) ?></td>
                    <td><?= htmlspecialchars($fila['Area']) ?></td>
                    <td>
                        <a href="editar.php?id=<?= $fila['id_equipo'] ?>" class="btn btn-sm btn-outline-warning">
                            <i class="bi bi-pencil-square"></i>
                        </a>
                        <a href="eliminar.php?id=<?= $fila['id_equipo'] ?>" class="btn btn-sm btn-outline-danger" onclick="return confirm('¿Seguro que deseas eliminar este equipo?');">
                            <i class="bi bi-trash"></i>
                        </a>
                    </td>
                </tr>
                <?php endforeach ?>
            </tbody>
        </table>
    </div>
    <div class="text-end text-muted">Total de filas: <?= count($equipos) ?></div>
</div>

<!-- Scripts de búsqueda y filtro -->
<script>
    const buscador = document.getElementById("buscador");
    const filtroArea = document.getElementById("filtro-area");
    const filas = document.querySelectorAll("tbody tr");

    function aplicarFiltros() {
        const texto = buscador.value.toLowerCase();
        const areaSeleccionada = filtroArea.value.toLowerCase();
        let total = 0;

        filas.forEach(fila => {
            const contenido = fila.innerText.toLowerCase();
            const areaCelda = fila.children[6].innerText.toLowerCase(); // Columna 7 = Área

            const coincideBusqueda = contenido.includes(texto);
            const coincideArea = areaSeleccionada === "" || areaCelda === areaSeleccionada;

            if (coincideBusqueda && coincideArea) {
                fila.style.display = "";
                total++;
            } else {
                fila.style.display = "none";
            }
        });

        document.querySelector(".text-end.text-muted").innerText = `Total de filas: ${total}`;
    }

    buscador.addEventListener("input", aplicarFiltros);
    filtroArea.addEventListener("change", aplicarFiltros);
</script>
</body>
</html>



