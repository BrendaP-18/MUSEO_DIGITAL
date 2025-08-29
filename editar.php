<?php
require_once "conexion.php";
$conexion = new Conexion();

$id = $_GET['id'];
$equipo = $conexion->query("SELECT * FROM equipo WHERE id_equipo = $id")->fetch();
$empleado = $conexion->query("SELECT * FROM empleado WHERE id_empleado = {$equipo['id_empleado']}")->fetch();

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $sqlEq = "UPDATE equipo SET Equipo=?, Descripcion=?, IP=?, MAC=?, NInventario=? WHERE id_equipo=?";
    $stmtEq = $conexion->prepare($sqlEq);
    $stmtEq->execute([
        $_POST['equipo'] ?? null,
        $_POST['descripcion'] ?? null,
        $_POST['ip'] ?? null,
        $_POST['mac'] ?? null,
        $_POST['inventario'] ?? null,
        $id
    ]);

    $sqlEmp = "UPDATE empleado SET Nombre=?, Apellido=?, Area=?, Cargo=?, fecha_nacimiento=? WHERE id_empleado=?";
    $stmtEmp = $conexion->prepare($sqlEmp);
    $stmtEmp->execute([
        $_POST['nombre'] ?? null,
        $_POST['apellido'] ?? null,
        $_POST['area'] ?? null,
        $_POST['cargo'] ?? null,
        $_POST['fecha_nacimiento'] ?? null,
        $equipo['id_empleado']
    ]);

    header("Location: index.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Editar equipo y empleado</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>

<body class="container py-5">
  <h2 class="mb-4">Editar equipo y empleado</h2>

  <div class="form-builder">
    <!-- Panel lateral -->
    <div class="sidebar">
      <p><strong>Editar campos:</strong></p>

      <h6>Datos del empleado</h6>
      <button onclick="addField('nombre', 'empleado')">Nombre</button>
      <button onclick="addField('apellido', 'empleado')">Apellido</button>
      <button onclick="addField('area', 'empleado')">Área</button>
      <button onclick="addField('cargo', 'empleado')">Cargo</button>
      <button onclick="addField('fecha_nacimiento', 'empleado')">Fecha de nacimiento</button>

      <div style="margin-top: 20px;"></div>

      <h6>Datos del equipo</h6>
      <button onclick="addField('equipo', 'equipo')">Equipo</button>
      <button onclick="addField('descripcion', 'equipo')">Descripción</button>
      <button onclick="addField('ip', 'equipo')">IP</button>
      <button onclick="addField('mac', 'equipo')">MAC</button>
      <button onclick="addField('inventario', 'equipo')">Inventario</button>
    </div>

    <!-- Contenido principal -->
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
          <button type="submit" class="btn btn-update">Actualizar</button>
          <a href="index.php" class="btn btn-secondary ms-2">Cancelar</a>
        </div>
      </form>
    </div>
  </div>

  <script>
    const fieldDefinitions = {
      nombre: { label: "Nombre", type: "text", value: "<?= $empleado['Nombre'] ?>" },
      apellido: { label: "Apellido", type: "text", value: "<?= $empleado['Apellido'] ?>" },
      area: { label: "Área", type: "text", value: "<?= $empleado['Area'] ?>" },
      cargo: { label: "Cargo", type: "text", value: "<?= $empleado['Cargo'] ?>" },
      fecha_nacimiento: { label: "Fecha de nacimiento", type: "date", value: "<?= $empleado['fecha_nacimiento'] ?>" },
      equipo: { label: "Equipo", type: "text", value: "<?= $equipo['Equipo'] ?>" },
      descripcion: { label: "Descripción", type: "textarea", value: "<?= $equipo['Descripcion'] ?>" },
      ip: { label: "IP", type: "text", value: "<?= $equipo['IP'] ?>" },
      mac: { label: "MAC", type: "text", value: "<?= $equipo['MAC'] ?>" },
      inventario: { label: "Número de Inventario", type: "text", value: "<?= $equipo['NInventario'] ?>" }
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
        textarea.value = field.value || "";
        formGroup.appendChild(label);
        formGroup.appendChild(textarea);
      } else {
        const input = document.createElement('input');
        input.type = field.type;
        input.name = fieldName;
        input.className = "form-control";
        input.value = field.value || "";
        formGroup.appendChild(label);
        formGroup.appendChild(input);
      }

      container.appendChild(formGroup);
      addedFields.add(fieldKey);
    }
  </script>
</body>
</html>
