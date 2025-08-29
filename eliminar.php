<?php
require_once "conexion.php"; // Aquí ya debe estar definida la clase Conexion

$conexion = new Conexion();

$id = $_GET['id'];
$conexion->prepare("DELETE FROM equipo WHERE id_equipo = ?")->execute([$id]);

header("Location: index.php");
exit();