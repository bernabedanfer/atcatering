<?php
if (session_status() === PHP_SESSION_NONE) { session_start(); }
$usuario = $_SESSION['usuario_activo'] ?? 'Usuario';
$rol = $_SESSION['rol_activo'] ?? 'Sin Rol';

// Detectar el archivo actual para marcar el menú en azul
$paginaActual = basename($_SERVER['PHP_SELF']); 
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Catering Alejandra</title>
    <link rel="stylesheet" href="estilos.css">
    <!-- Librería de Iconos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- ESTILOS PARA EL MENÚ DESPLEGABLE (COLAPSABLE) -->
    <style>
        .sidebar {
            transition: width 0.3s ease;
            overflow-x: hidden; 
            white-space: nowrap; 
        }
        .content-wrapper {
            transition: margin-left 0.3s ease;
        }
        
        /* ESTADO COLAPSADO */
        .sidebar.collapsed {
            width: 75px !important;
        }
        body.sidebar-collapsed .content-wrapper {
            margin-left: 75px !important;
        }
        
        /* Ocultar textos cuando está colapsado */
        .sidebar.collapsed .sidebar-header h2,
        .sidebar.collapsed .sidebar-menu li a span,
        .sidebar.collapsed .profile-info,
        .sidebar.collapsed .logout-btn-side span {
            display: none;
        }
        
        /* Centrar iconos y ajustar márgenes al colapsar */
        .sidebar.collapsed .sidebar-header {
            justify-content: center;
            padding: 20px 0;
        }
        .sidebar.collapsed .menu-btn {
            margin: 0;
        }
        .sidebar.collapsed .sidebar-menu li a,
        .sidebar.collapsed .logout-btn-side {
            justify-content: center;
            padding: 15px 0;
        }
        .sidebar.collapsed .sidebar-menu li a i,
        .sidebar.collapsed .logout-btn-side i {
            margin: 0;
            font-size: 1.3rem;
        }
        .sidebar.collapsed .sidebar-profile {
            justify-content: center;
            padding: 15px 0;
        }
        .sidebar.collapsed .profile-avatar {
            margin: 0;
        }
        .menu-btn {
            cursor: pointer;
        }
    </style>
</head>
<body class="dashboard-layout"> 
    <aside class="sidebar" id="sidebar">
        <div>
            <!-- Botón de las 3 líneas horizontales -->
            <div class="sidebar-header">
                <h2>Catering Alejandra</h2>
                <button class="menu-btn" id="menu-toggle"><i class="fa-solid fa-bars"></i></button>
            </div>

            <ul class="sidebar-menu">
                <!-- ============================================== -->
                <!-- MENÚ: JEFE DE PRODUCCIÓN                       -->
                <!-- ============================================== -->
                <?php if ($rol === 'Jefe de Producción'): ?>
                    <li><a href="MtoProducto.php" class="<?= ($paginaActual == 'MtoProducto.php') ? 'active' : '' ?>"><i class="fa-solid fa-cube"></i> <span>Registrar Producto</span></a></li>
                    <li><a href="MtoPack.php" class="<?= ($paginaActual == 'MtoPack.php') ? 'active' : '' ?>"><i class="fa-solid fa-boxes-stacked"></i> <span>Registrar Pack</span></a></li>
                <?php endif; ?>

                <!-- ============================================== -->
                <!-- MENÚ: ASISTENTE DE PRODUCCIÓN                  -->
                <!-- ============================================== -->
                <?php if ($rol === 'Asistente de Producción'): ?>
                    <li><a href="MtoOrden.php" class="<?= ($paginaActual == 'MtoOrden.php') ? 'active' : '' ?>"><i class="fa-solid fa-clipboard-list"></i> <span>Registrar Orden</span></a></li>
                    <li><a href="MtoInsumos.php" class="<?= ($paginaActual == 'MtoInsumos.php') ? 'active' : '' ?>"><i class="fa-solid fa-box-open"></i> <span>Solicitar Insumos</span></a></li>
                    <li><a href="MtoProduccion.php" class="<?= ($paginaActual == 'MtoProduccion.php') ? 'active' : '' ?>"><i class="fa-solid fa-industry"></i> <span>Registrar Producción</span></a></li>
                    <li><a href="MtoInforme.php" class="<?= ($paginaActual == 'MtoInforme.php') ? 'active' : '' ?>"><i class="fa-solid fa-file-signature"></i> <span>Informe de Orden</span></a></li>
                <?php endif; ?>

                <!-- ============================================== -->
                <!-- MENÚ: AUXILIAR DE ALMACÉN                      -->
                <!-- ============================================== -->
                <?php if ($rol === 'Auxiliar de Almacén'): ?>
                    <li><a href="MtoInsumo.php" class="<?= ($paginaActual == 'MtoInsumo.php') ? 'active' : '' ?>"><i class="fa-solid fa-boxes-stacked"></i> <span>Registrar Insumo</span></a></li>
                    <li><a href="MtoProveedor.php" class="<?= ($paginaActual == 'MtoProveedor.php') ? 'active' : '' ?>"><i class="fa-solid fa-truck-field"></i> <span>Registrar Proveedor</span></a></li>
                <?php endif; ?>
            </ul>
        </div>

        <div>
            <!-- Información del Perfil -->
            <div class="sidebar-profile">
                <div class="profile-avatar"><?= strtoupper(substr($usuario, 0, 1)) ?></div>
                <div class="profile-info">
                    <p><?= $rol ?></p>
                    <span><?= $usuario ?></span>
                </div>
            </div>
            <!-- Botón de Cerrar Sesión -->
            <a href="cerrar_sesion.php" class="logout-btn-side"><i class="fa-solid fa-arrow-right-from-bracket"></i> <span>Cerrar Sesión</span></a>
        </div>
    </aside>

    <!-- SCRIPT PARA ACTIVAR/DESACTIVAR EL MENÚ -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const menuToggle = document.getElementById('menu-toggle');
            const sidebar = document.getElementById('sidebar');
            const body = document.body;

            if (menuToggle && sidebar) {
                menuToggle.addEventListener('click', function() {
                    sidebar.classList.toggle('collapsed');
                    body.classList.toggle('sidebar-collapsed');
                });
            }
        });
    </script>

    <!-- Contenedor Principal (Cierra en footer.php) -->
    <div class="content-wrapper">