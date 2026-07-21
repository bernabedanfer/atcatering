<?php
session_start();

$usuario = $_POST['txtUsuario'] ?? '';
$password = $_POST['txtPassword'] ?? '';

// Arreglo con los actores del sistema y sus contraseñas
$usuarios_validos = [
    'jefeprod'      => ['pass' => 'Jefe2026*',   'rol' => 'Jefe de Producción'],
    'asistenteprod' => ['pass' => 'AsisP2026*',  'rol' => 'Asistente de Producción'],
    'empaquetador'  => ['pass' => 'Empaq2026*',  'rol' => 'Empaquetador'],
    'tecnicomant'   => ['pass' => 'Mant2026*',   'rol' => 'Técnico de Mantenimiento'],
    'analistainv'   => ['pass' => 'AnInv2026*',  'rol' => 'Analista de Inventario'],
    'auxalmacen'    => ['pass' => 'AuxAl2026*',  'rol' => 'Auxiliar de Almacén'],
    'asistenterrhh' => ['pass' => 'Rrhh2026*',   'rol' => 'Asistente de RRHH'],
    'gerente'       => ['pass' => 'Geren2026*',  'rol' => 'Gerente General'],
    'contador'      => ['pass' => 'Conta2026*',  'rol' => 'Contador'],
    'trabajador'    => ['pass' => 'Trab2026*',   'rol' => 'Trabajador']
];

// Verificación de credenciales
if (array_key_exists($usuario, $usuarios_validos) && $usuarios_validos[$usuario]['pass'] === $password) {
    $_SESSION['usuario_activo'] = $usuario;
    $_SESSION['rol_activo'] = $usuarios_validos[$usuario]['rol'];
    
    // ========================================================
    // REDIRECCIÓN DIRECTA SEGÚN EL ROL DEL USUARIO
    // ========================================================
    if ($_SESSION['rol_activo'] === 'Jefe de Producción') {
        header("Location: MtoProducto.php");
    } else if ($_SESSION['rol_activo'] === 'Asistente de Producción') {
        header("Location: MtoOrden.php");
    } else if ($_SESSION['rol_activo'] === 'Auxiliar de Almacén') {
        header("Location: MtoInsumo.php"); // Redirección nueva agregada
    } else {
        header("Location: dashboard.php"); // Por si entran otros roles
    }
    exit();
} else {
    $_SESSION['error'] = "Usuario o contraseña incorrectos.";
    header("Location: index.php");
    exit();
}
?>