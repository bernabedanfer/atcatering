<?php
include_once('conecta.php');
include_once('captura.php');
include_once('inicializador.php');

$mensajeRegistrar = "";
$mensajeBusqueda = "";
$tabActiva = "tab-registrar"; 

// ==========================================
// 1. LÓGICA DE REGISTRO
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Registrar') {
    $tabActiva = "tab-registrar";
    
    $codProveedor = $_POST['txtCodigo'] ?? '';
    $ruc          = $_POST['txtRuc'] ?? '';
    $razonSocial  = $_POST['txtRazonSocial'] ?? '';
    $direccion    = $_POST['txtDireccion'] ?? '';
    $telefono     = $_POST['txtTelefono'] ?? '';
    $correo        = $_POST['txtCorreo'] ?? '';

    // Validación 1: Campos vacíos
    if (empty($codProveedor) || empty($ruc) || empty($razonSocial) || empty($direccion) || empty($telefono) || empty($correo)) {
        $mensajeRegistrar = "⚠️ Advertencia: Todos los campos son obligatorios. Por favor, complete la información del proveedor.";
    } 
    // Validación 2: Formato del teléfono (9 dígitos y comience con 9)
    else if (!preg_match('/^9[0-9]{8}$/', $telefono)) {
        $mensajeRegistrar = "⚠️ Advertencia: El teléfono debe tener exactamente 9 dígitos y comenzar con el número 9.";
    } 
    else {
        try {
            // Inserción directa en la tabla Proveedor
            $sql = "INSERT INTO Proveedor (codProveedor, RUC, razonSocial, direccion, telefono, correo) 
                    VALUES ('$codProveedor', '$ruc', '$razonSocial', '$direccion', '$telefono', '$correo')";
            
            mysqli_query($cn, $sql);
            $mensajeRegistrar = "Proveedor registrado exitosamente.";
        } catch (mysqli_sql_exception $e) {
            // Error 1062: Código ya registrado
            if ($e->getCode() == 1062) {
                $mensajeRegistrar = "⚠️ Advertencia: El código de Proveedor ingresado ($codProveedor) ya está siendo usado. Por favor, cámbielo por otro.";
            } else {
                $mensajeRegistrar = "Error interno: " . $e->getMessage();
            }
        }
    }
}

// ==========================================
// 2. LÓGICA DE BÚSQUEDA Y LISTADO
// ==========================================
$listaProveedores = [];

if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $queryBusqueda = "SELECT codProveedor, RUC, razonSocial, direccion, telefono, correo 
                              FROM Proveedor 
                              WHERE codProveedor = '$codBusqueda'";
            $rsBusq = mysqli_query($cn, $queryBusqueda);
            if($rsBusq) {
                while($row = mysqli_fetch_array($rsBusq)) { $listaProveedores[] = $row; }
            }
            if (count($listaProveedores) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Código de Proveedor no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

// Carga del listado completo si no hay búsqueda activa
if (empty($listaProveedores) && empty($mensajeBusqueda)) {
    try {
        $queryListado = "SELECT codProveedor, RUC, razonSocial, direccion, telefono, correo 
                         FROM Proveedor 
                         ORDER BY codProveedor ASC";
        $rsList = mysqli_query($cn, $queryListado);
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { $listaProveedores[] = $row; }
        }
    } catch (Exception $e) {}
}

include_once('header.php'); 
?>

<header class="topbar"><div class="topbar-title">Gestión de Proveedores</div></header>

<main class="main-content">
    <div class="card">
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR PROVEEDOR          -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Registrar Nuevo Proveedor</h3>
            <form method="POST">
                
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Código del Proveedor (Solo números)</label>
                        <input type="number" name="txtCodigo" class="form-control" placeholder="Ej. 101" required>
                    </div>
                    <div>
                        <label>RUC (11 dígitos)</label>
                        <input type="text" name="txtRuc" class="form-control" maxlength="11" placeholder="Ej. 20601234567" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Razón Social / Nombre Comercial</label>
                    <input type="text" name="txtRazonSocial" class="form-control" placeholder="Ej. Distribuidora Avícola S.A.C." required>
                </div>

                <div class="form-group">
                    <label>Dirección</label>
                    <input type="text" name="txtDireccion" class="form-control" placeholder="Ej. Av. España 1234, Trujillo" required>
                </div>

                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Teléfono (9 dígitos, inicia con 9)</label>
                        <input type="text" name="txtTelefono" class="form-control" maxlength="9" placeholder="Ej. 987654321" required>
                    </div>
                    <div>
                        <label>Correo Electrónico</label>
                        <input type="email" name="txtCorreo" class="form-control" placeholder="Ej. contacto@distribuidora.com" required>
                    </div>
                </div>

                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary" style="margin-top: 10px;">Registrar Proveedor</button>
            </form>

            <?php 
            if ($mensajeRegistrar != '') {
                $color_mensaje = (strpos($mensajeRegistrar, 'Advertencia') !== false || strpos($mensajeRegistrar, 'Error') !== false) ? '#ef4444' : '#1d4ed8';
                echo "<p style='color: $color_mensaje; margin-top:15px; font-weight:600; clear:both;'>$mensajeRegistrar</p>"; 
            }
            ?>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: LISTADO Y BÚSQUEDA           -->
        <!-- ===================================== -->
        <div id="tab-listado" class="tab-content <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>">
            
            <form method="POST" style="display: flex; gap: 10px; margin-bottom: 20px;">
                <input type="number" name="txtBusqueda" class="form-control" placeholder="Buscar por código de proveedor..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoProveedor.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todos</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr>
                        <th>Código</th>
                        <th>RUC</th>
                        <th>Razón Social</th>
                        <th>Dirección</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                    </tr>
                    <?php 
                    if(count($listaProveedores) > 0) {
                        foreach($listaProveedores as $prov): ?>
                            <tr>
                                <td><?= $prov[0] ?></td>
                                <td><?= $prov[1] ?></td>
                                <td style="font-weight: 500; color: #0f172a;"><?= $prov[2] ?></td>
                                <td><?= $prov[3] ?></td>
                                <td><?= $prov[4] ?></td>
                                <td><?= $prov[5] ?></td>
                            </tr>
                        <?php endforeach; 
                    } else {
                        echo "<tr><td colspan='6' style='text-align:center; color:#64748b;'>No hay proveedores registrados aún.</td></tr>";
                    }
                    ?>
                </table>
            <?php endif; ?>
        </div>
    </div>
</main>

<script>
function openTab(evt, tabName) {
    let tabcontent = document.getElementsByClassName("tab-content");
    for (let i = 0; i < tabcontent.length; i++) tabcontent[i].classList.remove("active");
    let tablinks = document.getElementsByClassName("tab-link");
    for (let i = 0; i < tablinks.length; i++) tablinks[i].classList.remove("active");
    document.getElementById(tabName).classList.add("active");
    evt.currentTarget.classList.add("active");
}
</script>
</body>
</html>