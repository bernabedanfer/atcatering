<?php
session_start();
if (!isset($_SESSION['usuario_activo'])) { header("Location: index.php"); exit(); }
$rol = $_SESSION['rol_activo'];
include('header.php');
?>
<div class="card">
    <div class="card-header">
        <h3>Panel Principal</h3>
    </div>
    <p>Has iniciado sesión correctamente con el rol de: <strong><?php echo $rol; ?></strong></p>
    <br>
    <h4>Accesos Directos (Sprint 1)</h4>
    <ul style="margin-top:15px; margin-left: 20px; line-height: 1.8;">
        <?php if ($rol === 'Jefe de Producción'): ?>
            <li><a href="MtoProducto.php" style="color:#455a64; text-decoration:none; font-weight:bold;">Ir a Registrar Producto</a></li>
            <li><a href="MtoPack.php" style="color:#455a64; text-decoration:none; font-weight:bold;">Ir a Registrar Pack</a></li>
        <?php elseif ($rol === 'Asistente de Producción'): ?>
            <li><a href="MtoOrden.php" style="color:#455a64; text-decoration:none; font-weight:bold;">Ir a Registrar Orden de Producción</a></li>
            <li><a href="MtoInsumos.php" style="color:#455a64; text-decoration:none; font-weight:bold;">Ir a Solicitud de Insumos</a></li>
        <?php else: ?>
            <li>Sin accesos asignados en este sprint.</li>
        <?php endif; ?>
    </ul>
</div>
<?php include('footer.php'); ?>