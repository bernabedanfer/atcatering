<?php
include_once('conecta.php');
include_once('captura.php');
include_once('inicializador.php');

$mensajeRegistrar = "";
$mensajeActualizar = "";
$mensajeBusqueda = "";
$tabActiva = "tab-registrar"; 

// ==========================================
// 1. OBTENER PRODUCTOS PARA MAPEAR NOMBRES 
// ==========================================
$listaProductos = [];
$mapaProductos = [];
try {
    $rsProd = mysqli_query($cn, "CALL sp_ListarProducto()");
    if($rsProd) { 
        while($row = mysqli_fetch_array($rsProd)) { 
            $listaProductos[] = $row; 
            $mapaProductos[$row[0]] = $row[2]; // codProd => nombre
        }
        while(mysqli_next_result($cn)){;} 
    }
} catch (Exception $e) {}


// ==========================================
// 2. LÓGICA DE REGISTRO AUTOMATIZADO
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Registrar') {
    $tabActiva = "tab-registrar";
    $codPack = getCodigo();
    $nombre = getNombre();
    
    $productos = $_POST['productos'] ?? [];
    $cantidades = $_POST['cantidades'] ?? [];
    
    // Armar la descripción automáticamente
    $descArr = [];
    for ($i = 0; $i < count($productos); $i++) {
        if (!empty($productos[$i]) && $cantidades[$i] > 0) {
            $nombreProd = $mapaProductos[$productos[$i]] ?? 'Producto';
            $descArr[] = $cantidades[$i] . " " . $nombreProd; 
        }
    }
    $descripcionGenerada = implode(", ", $descArr); 
    
    if (strlen($descripcionGenerada) > 45) {
        $descripcionGenerada = substr($descripcionGenerada, 0, 42) . "...";
    }
    if (empty($descripcionGenerada)) {
        $descripcionGenerada = "Pack sin descripción detallada";
    }

    try {
        // Se envía un 1 por defecto al estado
        $sqlPack = "CALL sp_RegistrarPackProducto('$codPack', '$nombre', '$descripcionGenerada', 1)";
        mysqli_query($cn, $sqlPack);
        
        for ($i = 0; $i < count($productos); $i++) {
            $codProd = $productos[$i];
            $cant = $cantidades[$i];
            if (!empty($codProd) && $cant > 0) {
                $sqlDetalle = "CALL sp_RegistrarDetallePack('$codProd', '$codPack', '$cant')";
                mysqli_query($cn, $sqlDetalle);
            }
        }
        $mensajeRegistrar = "Pack y sus productos registrados exitosamente.";
        
    } catch (mysqli_sql_exception $e) {
        if ($e->getCode() == 1062) {
            $mensajeRegistrar = "⚠️ Advertencia: El código de Pack ingresado ($codPack) ya fue usado. Por favor, cámbielo por otro.";
        } else {
            $mensajeRegistrar = "Error interno: " . $e->getMessage();
        }
    }
}

// ==========================================
// 3. LÓGICA DE ACTUALIZACIÓN
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Actualizar') {
    $tabActiva = "tab-actualizar";
    $codigo = getCodigo();
    $nombre = getNombre();
    $descripcion = getDescripcion(); 
    
    try {
        // Verificar si el código existe en la BD
        $rsCheck = mysqli_query($cn, "SELECT codPackProdu FROM Pack_Productos WHERE codPackProdu = '$codigo'");
        
        if(mysqli_num_rows($rsCheck) > 0) {
            while(mysqli_next_result($cn)){;} 
            
            // Usamos el procedimiento almacenado para actualizar (pasando 1 al estado por defecto)
            $sql = "CALL sp_ActualizarPackProducto('$codigo', '$nombre', '$descripcion', 1)";
            mysqli_query($cn, $sql);
            $mensajeActualizar = "Pack actualizado exitosamente.";
        } else {
            while(mysqli_next_result($cn)){;} 
            $mensajeActualizar = "⚠️ Advertencia: El código de Pack ingresado ($codigo) no existe. No se puede actualizar.";
        }
    } catch (mysqli_sql_exception $e) {
        $mensajeActualizar = "Error interno: " . $e->getMessage();
    }
}


// ==========================================
// 4. LÓGICA DE BÚSQUEDA Y LISTADO
// ==========================================
$listaPacks = [];

if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $rsList = mysqli_query($cn, "CALL sp_BuscarPackProductoCodigo('$codBusqueda')");
            if($rsList) { 
                while($row = mysqli_fetch_array($rsList)) { $listaPacks[] = $row; }
                while(mysqli_next_result($cn)){;} 
            }
            if (count($listaPacks) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Código de Pack no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

if (empty($listaPacks) && empty($mensajeBusqueda)) {
    try {
        $rsList = mysqli_query($cn, "CALL sp_ListarPackProductos()");
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { $listaPacks[] = $row; }
            while(mysqli_next_result($cn)){;} 
        }
    } catch (Exception $e) {}
}

include_once('header.php'); 
?>

<style>
    .product-row { display: flex; gap: 15px; margin-bottom: 12px; }
    .product-row select { flex: 1; }
    .product-row input[type="number"] { width: 100px; text-align: center; }
    .btn-add-row { color: #1d4ed8; text-decoration: none; font-size: 0.85rem; font-weight: 600; display: inline-flex; align-items: center; gap: 5px; margin-top: 5px; }
    .btn-add-row:hover { text-decoration: underline; }
</style>

<header class="topbar"><div class="topbar-title">Gestión de Packs</div></header>

<main class="main-content">
    <div class="card">
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-actualizar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-actualizar')">Actualizar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR PACK               -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Registrar Pack de Productos</h3>
            <form method="POST">
                <div class="form-group">
                    <label>Código del Pack (Solo números)</label>
                    <input type="number" name="txtCodigo" class="form-control" placeholder="Ej. 1" required>
                </div>
                <div class="form-group">
                    <label>Nombre del Pack</label>
                    <input type="text" name="txtNombre" class="form-control" placeholder="Ej. Choco maestro" required>
                </div>
                
                <div class="form-group">
                    <label>Descripción (Seleccione los productos que lo conforman)</label>
                    <div id="productos-container">
                        <div class="product-row">
                            <select name="productos[]" class="form-control" required>
                                <option value="">Seleccione un producto...</option>
                                <?php foreach($listaProductos as $prod): ?>
                                    <option value="<?= $prod[0] ?>"><?= $prod[2] ?></option>
                                <?php endforeach; ?>
                            </select>
                            <input type="number" name="cantidades[]" class="form-control" value="1" min="1" required>
                        </div>
                    </div>
                    <a href="#" class="btn-add-row" onclick="agregarFilaProducto(); return false;">
                        + Añadir otro producto
                    </a>
                </div>

                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary" style="margin-top: 15px;">Registrar Pack</button>
            </form>

            <?php 
            if ($mensajeRegistrar != '') {
                $color_mensaje = (strpos($mensajeRegistrar, 'Advertencia') !== false || strpos($mensajeRegistrar, 'Error') !== false) ? '#ef4444' : '#1d4ed8';
                echo "<p style='color: $color_mensaje; margin-top:15px; font-weight:600; clear:both;'>$mensajeRegistrar</p>"; 
            }
            ?>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: ACTUALIZAR PACK              -->
        <!-- ===================================== -->
        <div id="tab-actualizar" class="tab-content <?= ($tabActiva == 'tab-actualizar') ? 'active' : '' ?>">
            <h3 class="form-title">Actualizar Pack Existente</h3>
            <form method="POST">
                <div class="form-group">
                    <label>Código del Pack a Actualizar</label>
                    <input type="number" name="txtCodigo" class="form-control" placeholder="Ingrese el código existente" required>
                </div>
                <div class="form-group">
                    <label>Nuevo Nombre del Pack</label>
                    <input type="text" name="txtNombre" class="form-control" placeholder="Ej. Choco maestro" required>
                </div>
                <div class="form-group">
                    <label>Nueva Descripción Manual</label>
                    <textarea name="txtDescripcion" class="form-control" placeholder="Modifique la descripción del pack..." required></textarea>
                </div>
                <button type="submit" name="btnAccion" value="Actualizar" class="btn-primary" style="background-color: #059669;">Actualizar Pack</button>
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
                <input type="number" name="txtBusqueda" class="form-control" placeholder="Buscar por código de pack..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoPack.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todos</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr><th>Código</th><th>Nombre</th><th>Descripción Autogenerada</th></tr>
                    <?php foreach($listaPacks as $pack): ?>
                        <tr>
                            <td><?= $pack[0] ?></td>
                            <td><?= $pack[1] ?></td>
                            <td style="font-style: italic; color: #64748b;"><?= $pack[2] ?></td>
                        </tr>
                    <?php endforeach; ?>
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

function agregarFilaProducto() {
    const container = document.getElementById('productos-container');
    const filaBase = container.querySelector('.product-row');
    const nuevaFila = filaBase.cloneNode(true);
    
    nuevaFila.querySelector('select').value = '';
    nuevaFila.querySelector('input[type="number"]').value = '1';
    
    container.appendChild(nuevaFila);
}
</script>
</body></html>