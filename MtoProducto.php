<?php
include_once('conecta.php');
include_once('captura.php');
include_once('inicializador.php');

$mensajeRegistrar = "";
$mensajeActualizar = "";
$mensajeBusqueda = "";

// Variable para controlar qué pestaña se queda abierta después de hacer un clic
$tabActiva = "tab-registrar"; 

// ==========================================
// 1. LÓGICA DE REGISTRO
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Registrar') {
    $tabActiva = "tab-registrar";
    $sql = "CALL sp_RegistrarProducto('".getCodigo()."', '".getDescripcion()."', '".getNombre()."', '".getUnidad()."')";
    
    try {
        $rs = mysqli_query($cn, $sql);
        $mensajeRegistrar = "Producto registrado exitosamente.";
    } catch (mysqli_sql_exception $e) {
        if ($e->getCode() == 1062) {
            $mensajeRegistrar = "⚠️ Advertencia: El código ingresado (" . getCodigo() . ") ya fue usado. Por favor, cámbielo por otro.";
        } else {
            $mensajeRegistrar = "Error interno: " . $e->getMessage();
        }
    }
}

// ==========================================
// 2. LÓGICA DE ACTUALIZACIÓN
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Actualizar') {
    $tabActiva = "tab-actualizar";
    $codigo = getCodigo();
    
    try {
        // Primero verificamos si el código existe en la BD
        $rsCheck = mysqli_query($cn, "SELECT codProd FROM Producto WHERE codProd = '$codigo'");
        
        if(mysqli_num_rows($rsCheck) > 0) {
            while(mysqli_next_result($cn)){;} // Limpiar la conexión de la consulta anterior
            
            // El SP de actualización requiere este orden: codProd, descripcion, nombre, uMedida
            $sql = "CALL sp_ActualizarProducto('$codigo', '".getDescripcion()."', '".getNombre()."', '".getUnidad()."')";
            mysqli_query($cn, $sql);
            $mensajeActualizar = "Producto actualizado exitosamente.";
        } else {
            while(mysqli_next_result($cn)){;} // Limpiar
            $mensajeActualizar = "⚠️ Advertencia: El código ingresado ($codigo) no existe. No se puede actualizar.";
        }
    } catch (mysqli_sql_exception $e) {
        $mensajeActualizar = "Error interno: " . $e->getMessage();
    }
}

// ==========================================
// 3. LÓGICA DE BÚSQUEDA Y LISTADO
// ==========================================
$listaProductos = [];

if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $rsList = mysqli_query($cn, "CALL sp_BuscarProducto('$codBusqueda')");
            if($rsList) { 
                while($row = mysqli_fetch_array($rsList)) { $listaProductos[] = $row; }
                while(mysqli_next_result($cn)){;} 
            }
            // Si el arreglo queda vacío, significa que no se encontró el producto
            if (count($listaProductos) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Código no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

// Si no se ha buscado nada o se borró la búsqueda, listamos todos por defecto
if (empty($listaProductos) && empty($mensajeBusqueda)) {
    try {
        $rsList = mysqli_query($cn, "CALL sp_ListarProducto()");
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { $listaProductos[] = $row; }
            while(mysqli_next_result($cn)){;} 
        }
    } catch (Exception $e) {}
}

include_once('header.php'); 
?>

<header class="topbar"><div class="topbar-title">Gestión de Productos</div></header>

<main class="main-content">
    <div class="card">
        <!-- Pestañas (Las clases 'active' ahora se asignan dinámicamente según la acción) -->
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-actualizar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-actualizar')">Actualizar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR PRODUCTO           -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Registrar Nuevo Producto</h3>
            <form method="POST">
                <div class="form-group">
                    <label>Código del Producto (Solo números)</label>
                    <input type="number" name="txtCodigo" class="form-control" placeholder="Ej. 12" required>
                </div>
                <div class="form-group">
                    <label>Nombre del Producto</label>
                    <input type="text" name="txtNombre" class="form-control" placeholder="Ej. Alfajor especial mini" required>
                </div>
                <div class="form-group">
                    <label>Descripción</label>
                    <textarea name="txtDescripcion" class="form-control" placeholder="Detalles del producto..." required></textarea>
                </div>
                <div class="form-group">
                    <label>Unidad de Medida</label>
                    <select name="txtUnidad" class="form-control">
                        <option value="Unidad">Unidad</option>
                        <option value="Vaso">Vaso</option>
                        <option value="Kilogramo">Kilogramo</option>
                        <option value="Litro">Litro</option>
                    </select>
                </div>
                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary">Registrar Producto</button>
            </form>
            <?php 
            if ($mensajeRegistrar != '') {
                $color_mensaje = (strpos($mensajeRegistrar, 'Advertencia') !== false || strpos($mensajeRegistrar, 'Error') !== false) ? '#ef4444' : '#1d4ed8';
                echo "<p style='color: $color_mensaje; margin-top:15px; font-weight:600; clear:both;'>$mensajeRegistrar</p>"; 
            }
            ?>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: ACTUALIZAR PRODUCTO          -->
        <!-- ===================================== -->
        <div id="tab-actualizar" class="tab-content <?= ($tabActiva == 'tab-actualizar') ? 'active' : '' ?>">
            <h3 class="form-title">Actualizar Producto Existente</h3>
            <form method="POST">
                <div class="form-group">
                    <label>Código del Producto a Actualizar</label>
                    <input type="number" name="txtCodigo" class="form-control" placeholder="Ingrese el código existente" required>
                </div>
                <div class="form-group">
                    <label>Nuevo Nombre del Producto</label>
                    <input type="text" name="txtNombre" class="form-control" placeholder="Ej. Alfajor especial mini" required>
                </div>
                <div class="form-group">
                    <label>Nueva Descripción</label>
                    <textarea name="txtDescripcion" class="form-control" placeholder="Actualice los detalles..." required></textarea>
                </div>
                <div class="form-group">
                    <label>Nueva Unidad de Medida</label>
                    <select name="txtUnidad" class="form-control">
                        <option value="Unidad">Unidad</option>
                        <option value="Vaso">Vaso</option>
                        <option value="Kilogramo">Kilogramo</option>
                        <option value="Litro">Litro</option>
                    </select>
                </div>
                <button type="submit" name="btnAccion" value="Actualizar" class="btn-primary" style="background-color: #059669;">Actualizar Producto</button>
            </form>
            <?php 
            if ($mensajeActualizar != '') {
                $color_mensaje = (strpos($mensajeActualizar, 'Advertencia') !== false || strpos($mensajeActualizar, 'Error') !== false) ? '#ef4444' : '#059669';
                echo "<p style='color: $color_mensaje; margin-top:15px; font-weight:600; clear:both;'>$mensajeActualizar</p>"; 
            }
            ?>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: LISTADO Y BÚSQUEDA           -->
        <!-- ===================================== -->
        <div id="tab-listado" class="tab-content <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>">
            
            <form method="POST" style="display: flex; gap: 10px; margin-bottom: 20px;">
                <input type="number" name="txtBusqueda" class="form-control" placeholder="Buscar por código de producto..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoProducto.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todos</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr>
                        <th>Código</th>
                        <th>Nombre</th>
                        <th>Descripción</th>
                        <th>U. Medida</th>
                    </tr>
                    <?php foreach($listaProductos as $prod): ?>
                        <tr>
                            <td><?= $prod[0] ?></td>
                            <td><?= $prod[2] ?></td>
                            <td><?= $prod[1] ?></td>
                            <td><?= $prod[3] ?></td>
                        </tr>
                    <?php endforeach; ?>
                </table>
            <?php endif; ?>
        </div>
    </div>
</main>

<script>
function openTab(evt, tabName) {
    let i, tabcontent, tablinks;
    tabcontent = document.getElementsByClassName("tab-content");
    for (i = 0; i < tabcontent.length; i++) { tabcontent[i].classList.remove("active"); }
    tablinks = document.getElementsByClassName("tab-link");
    for (i = 0; i < tablinks.length; i++) { tablinks[i].classList.remove("active"); }
    document.getElementById(tabName).classList.add("active");
    evt.currentTarget.classList.add("active");
}
</script>
</body>
</html>