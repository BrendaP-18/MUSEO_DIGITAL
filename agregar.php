<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
require_once "conexion.php";
$conexion = new Conexion();

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $sqlEmp = "INSERT INTO empleado (Nombre, Apellido, Area, Cargo, fecha_nacimiento) VALUES (?, ?, ?, ?, ?)";
    $stmtEmp = $conexion->prepare($sqlEmp);
    $stmtEmp->execute([
        $_POST['nombre'],
        $_POST['apellido'],
        $_POST['area'],
        $_POST['cargo'],
        $_POST['fecha_nacimiento']
    ]);
    
    $idEmpleado = $conexion->lastInsertId();

    $id_equipo   = $_POST['equipo'] ?? null;
    $descripcion = $_POST['descripcion'] ?? null;
    $ip          = $_POST['ip'] ?? null;
    $mac         = $_POST['mac'] ?? null;
    $inventario  = $_POST['inventario'] ?? null;

    if ($id_equipo && $descripcion && $ip && $mac && $inventario && $idEmpleado) {
        $sqlEq = "INSERT INTO equipo (Descripcion, IP, MAC, NInventario, id_empleado, Equipo)
                  VALUES (?, ?, ?, ?, ?, ?)";
        $stmtEq = $conexion->prepare($sqlEq);
        $stmtEq->execute([
            $descripcion,
            $ip,
            $mac,
            $inventario,
            $idEmpleado,
            $id_equipo
        ]);
        header("Location: index.php");
        exit();
    } else {
        echo "Todos los campos son obligatorios.";
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Agregar nuevo equipo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body class="container py-5">
  <h2 class="mb-4">Agregar equipo y empleado</h2>

  <div class="form-builder">
    <!-- Panel izquierdo -->
    <div class="sidebar">

      <h6>Datos del empleado</h6>
      <button onclick="addField('nombre', 'empleado')">Nombre</button>
      <button onclick="addField('apellido', 'empleado')">Apellido</button>
      <button onclick="addField('area', 'empleado')">Área</button>
      <button onclick="addField('cargo', 'empleado')">Cargo</button>
      <button onclick="addField('fecha_nacimiento', 'empleado')">Fecha de nacimiento</button>

      <div style="margin-top: 50px;"></div>
      

      <h6>Datos del equipo</h6>
      <button onclick="addField('equipo', 'equipo')">Equipo</button>
      <button onclick="addField('descripcion', 'equipo')">Descripción</button>
      <button onclick="addField('ip', 'equipo')">IP</button>
      <button onclick="addField('mac', 'equipo')">MAC</button>
      <button onclick="addField('inventario', 'equipo')">Inventario</button>
    </div>

    <!-- Formulario -->
    <div class="form-content">
      <form method="POST" id="dynamicForm">
        <div>
          <h4>Datos del empleado</h4>
          <div id="empleadoFields"></div>
        </div>

        <div class="mt-4">
          <h4>Datos del equipo</h4>
          <div id="equipoFields"></div>
        </div>

        <div class="mt-4">
          <button type="submit" class="btn btn-next">Guardar</button>
          <a href="index.php" class="btn btn-secondary ms-2">Cancelar</a>
        </div>
      </form>
    </div>
  </div>

  <script>
    const fieldDefinitions = {
      nombre: { label: "Nombre", type: "text" },
      apellido: { label: "Apellido", type: "text" },
      area: { label: "Área", type: "text" },
      cargo: { label: "Cargo", type: "text" },
      fecha_nacimiento: { label: "Fecha de nacimiento", type: "date" },
      equipo: { label: "Equipo", type: "text" },
      descripcion: { label: "Descripción", type: "textarea" },
      ip: { label: "IP", type: "text" },
      mac: { label: "MAC", type: "text" },
      inventario: { label: "Número de Inventario", type: "text" }
    };

    const addedFields = new Set();

    function addField(fieldName, section) {
      const fieldKey = section + "_" + fieldName;
      if (addedFields.has(fieldKey)) return;

      const field = fieldDefinitions[fieldName];
      const container = document.getElementById(section + 'Fields');

      const formGroup = document.createElement('div');
      formGroup.className = "mb-3";

      const label = document.createElement('label');
      label.textContent = field.label;
      label.className = "form-label";

      if (field.type === "textarea") {
        const textarea = document.createElement('textarea');
        textarea.name = fieldName;
        textarea.className = "form-control";
        formGroup.appendChild(label);
        formGroup.appendChild(textarea);
      } else {
        const input = document.createElement('input');
        input.type = field.type;
        input.name = fieldName;
        input.className = "form-control";
        formGroup.appendChild(label);
        formGroup.appendChild(input);
      }

      container.appendChild(formGroup);
      addedFields.add(fieldKey);
    }
  </script>
</body>
</html>