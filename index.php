<?php session_start(); ?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Catering Alejandra - Login</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>

<div class="login-wrapper">
    <div class="login-container">
        <h1>Catering Alejandra</h1>
        <h2>Sistema Integrado de Gestión 2026</h2>

        <?php if(isset($_SESSION['error'])): ?>
            <p class="error"><?php echo $_SESSION['error']; unset($_SESSION['error']); ?></p>
        <?php endif; ?>

        <form action="login.php" method="POST">
            <div class="login-group">
                <label>Usuario</label>
                <input type="text" name="txtUsuario" placeholder="Ej: jefeprod" required>
            </div>
            
            <div class="login-group">
                <label>Contraseña</label>
                <input type="password" name="txtPassword" placeholder="......" required>
            </div>

            <button type="submit" class="btn-login">Iniciar Sesión</button>
        </form>

        <div class="usuarios-disp">
            <p><strong>Usuarios disponibles:</strong></p>
            <p>jefeprod / asistenteprod / empaquetador / tecnicomant<br>
               analistainv / auxalmacen / asistenterrhh<br>
               gerente / contador / trabajador</p>
        </div>
    </div>
</div>

</body>
</html>