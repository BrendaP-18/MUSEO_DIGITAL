<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
session_start();

require "conexion.php";
$conexion = new Conexion(); // Usamos tu clase PDO

$email = $_POST['email'];
$pass  = $_POST['password'];

$sql = "SELECT * FROM usuarios WHERE email = ?";
$stmt = $conexion->prepare($sql);
$stmt->execute([$email]);
$row = $stmt->fetch(PDO::FETCH_ASSOC);

if ($row) {
    if ($row['password'] === $pass || password_verify($pass, $row['password'])) {
        $_SESSION['usuario'] = $row['email'];
        header("Location: vista.php");
        exit();
    }
}

echo "<script>alert('Correo o contraseña incorrectos'); window.location='index.php';</script>";
