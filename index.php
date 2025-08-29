<?php
session_start();
if (isset($_SESSION['usuario'])) {
    header("Location: vista.php");
    exit();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>

<body>
  <div class="auth-login">   
    <div class="login-container">
      <div class="login-form">
        <h2>Bienvenido!</h2>
        <p>Inicie sesión con su cuenta</p>

        <form action="validar.php" method="POST" autocomplete="on">
          <div class="input-box">
            <input type="email" name="email" placeholder="E-mail" required>
          </div>
          <div class="input-box">
            <input id="pwd" type="password" name="password" placeholder="Password" required>
            <button class="reveal" type="button" aria-label="Mostrar/ocultar"
              onclick="const i=document.getElementById('pwd'); i.type=i.type==='password'?'text':'password';">👁️</button>
          </div>
          <button class="btn" type="submit" style="margin-top:30px;">INICIAR SESIÓN</button>
        </form>
      </div>

      <div class="welcome-section">
        <div>
            <img src="img/LOGO-AGENCIA.png" alt="Imagen de bienvenida" class="welcome-img">
        </div>
      </div>
    </div>
  </div>
</body>
</html>