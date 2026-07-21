<?php
include_once('conecta.php');
include_once('captura.php');
include_once('inicializador.php');

$mensajeRegistrar = "";
$mensajeBusqueda = "";
$tabActiva = "tab-registrar"; 

// ==========================================
// 1. LÓGICA DE REGISTRO DE PRODUCCIÓN
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Registrar') {
    $tabActiva = "tab-registrar";
    
    $codProduccion = $_POST['txtCodigo'] ?? '';
    $fecha = $_POST['txtFecha'] ?? '';
    $observacion = $_POST['txtObservacion'] ?? '';
    $codOrden = $_POST['txtOrden'] ?? '';
    
    $codProd = $_POST['hddCodProd'] ?? '';
    $cantidadElaborada = $_POST['txtCantidadElaborada'] ?? '';

    if (empty($codProduccion) || empty($fecha) || empty($observacion) || empty($codOrden) || empty($cantidadElaborada)) {
        $mensajeRegistrar = "⚠️ Advertencia: Todos los campos son obligatorios. Asegúrese de llenar la cantidad elaborada y la observación.";
    } else {
        try {
            // Registrar Cabecera[cite: 1]
            $sqlCabecera = "CALL sp_RegistrarProduccion('$codProduccion', '$fecha', '$observacion', '$codOrden')";
            mysqli_query($cn, $sqlCabecera);
            
            // Registrar Detalle[cite: 1]
            if (!empty($codProd)) {
                $sqlDetalle = "CALL sp_RegistrarDetalleProduccionProducto('$codProduccion', '$codProd', '$cantidadElaborada')";
                mysqli_query($cn, $sqlDetalle);
            }
            
            $mensajeRegistrar = "Producción registrada exitosamente.";
        } catch (mysqli_sql_exception $e) {
            if ($e->getCode() == 1062) {
                $mensajeRegistrar = "⚠️ Advertencia: El código de Producción ingresado ($codProduccion) ya está siendo usado. Por favor, cámbielo por otro.";
            } else {
                $mensajeRegistrar = "Error interno: " . $e->getMessage();
            }
        }
    }
}

// ==========================================
// 2. OBTENER ÓRDENES PENDIENTES PARA EL DESPLEGABLE
// ==========================================
$listaOrdenes = [];
try {
    $rsOrd = mysqli_query($cn, "CALL sp_ListarDetalleOrdenProduccion()");
    if($rsOrd) { 
        while($row = mysqli_fetch_array($rsOrd)) { 
            $codOrd = $row[0];
            // Agrupamos por código de orden para evitar duplicados visuales en el combo
            $listaOrdenes[$codOrd] = [
                'codOrden' => $row[0],
                'codProd'  => $row[1],
                'producto' => $row[2],
                'cantidad' => $row[5]
            ];
        }
        while(mysqli_next_result($cn)){;} 
    }
} catch (Exception $e) {}

// ==========================================
// 3. LÓGICA DE BÚSQUEDA Y LISTADO (CORREGIDA)
// ==========================================
$listaProducciones = [];

if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $queryBusqueda = "SELECT pp.codProduccion, pp.fecProduccion, pp.Orden_Produccion_codOrProduccion, 
                                     pr.nombre, dpp.cantidadElaborada, pp.observacion 
                              FROM Produccion_Productos pp 
                              INNER JOIN Detalle_Produccion_Producto dpp ON pp.codProduccion = dpp.Produccion_Productos_codProduccion 
                              INNER JOIN Producto pr ON dpp.Producto_codProd = pr.codProd 
                              WHERE pp.codProduccion = '$codBusqueda'";
            $rsBusq = mysqli_query($cn, $queryBusqueda);
            if($rsBusq) {
                while($row = mysqli_fetch_array($rsBusq)) { 
                    $codProdUnico = $row[0];
                    // Aseguramos que solo se guarde una vez el código de producción
                    if (!isset($listaProducciones[$codProdUnico])) {
                        $listaProducciones[$codProdUnico] = $row; 
                    }
                }
            }
            if (count($listaProducciones) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Código de Producción no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

if (empty($listaProducciones) && empty($mensajeBusqueda)) {
    try {
        $queryListado = "SELECT pp.codProduccion, pp.fecProduccion, pp.Orden_Produccion_codOrProduccion, 
                                pr.nombre, dpp.cantidadElaborada, pp.observacion 
                         FROM Produccion_Productos pp 
                         INNER JOIN Detalle_Produccion_Producto dpp ON pp.codProduccion = dpp.Produccion_Productos_codProduccion 
                         INNER JOIN Producto pr ON dpp.Producto_codProd = pr.codProd 
                         ORDER BY pp.codProduccion DESC";
        $rsList = mysqli_query($cn, $queryListado);
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { 
                $codProdUnico = $row[0];
                // Aseguramos que solo se guarde una fila por código de producción en el listado
                if (!isset($listaProducciones[$codProdUnico])) {
                    $listaProducciones[$codProdUnico] = $row; 
                }
            }
        }
    } catch (Exception $e) {}
}

include_once('header.php'); 
?>

<style>
    .info-box { background-color: #f8fafc; border: 1px solid #e2e8f0; border-radius: 8px; padding: 15px 20px; margin-bottom: 20px; color: #334155; font-size: 0.95rem; }
    .info-box h4 { margin: 0 0 5px 0; color: #0f172a; font-size: 1rem; }
    .placeholder-text { color: #94a3b8; font-style: italic; margin: 0; }
    .resaltado { color: #1d4ed8; font-weight: bold; }
</style>

<header class="topbar"><div class="topbar-title">Registrar Producción de Productos</div></header>

<main class="main-content">
    <div class="card">
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR PRODUCCIÓN         -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Confirmación de Producción</h3>
            <form method="POST">
                
                <!-- Campos ocultos para enviar a PHP -->
                <input type="hidden" name="hddCodProd" id="hddCodProd">

                <!-- SECCIÓN: SELECCIÓN DE ORDEN -->
                <div class="form-group">
                    <label>Orden de Producción Pendiente</label>
                    <select name="txtOrden" id="cboOrden" class="form-control" onchange="mostrarInfoOrden()" required>
                        <option value="">Seleccione una orden de producción...</option>
                        <?php foreach($listaOrdenes as $ord): ?>
                            <option value="<?= $ord['codOrden'] ?>" 
                                    data-codprod="<?= $ord['codProd'] ?>"
                                    data-producto="<?= htmlspecialchars($ord['producto']) ?>" 
                                    data-cantidad="<?= $ord['cantidad'] ?>">
                                Orden #<?= $ord['codOrden'] ?> - <?= htmlspecialchars($ord['producto']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <!-- RECUADRO GRIS DE INFORMACIÓN -->
                <div class="info-box" id="boxDetalleOrden">
                    <p class="placeholder-text">Seleccione una orden para ver el producto a elaborar y su cantidad esperada...</p>
                </div>

                <!-- SECCIÓN: DATOS DE PRODUCCIÓN -->
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Código de Producción (Solo números)</label>
                        <input type="number" name="txtCodigo" class="form-control" placeholder="Ej: 1" required>
                    </div>
                    <div>
                        <label>Fecha de Producción</label>
                        <input type="date" name="txtFecha" class="form-control" required>
                    </div>
                </div>

                <!-- SECCIÓN: RESULTADOS REALES -->
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 2fr; gap: 20px;">
                    <div>
                        <label>Cantidad Real Elaborada</label>
                        <input type="number" name="txtCantidadElaborada" class="form-control" placeholder="Ej: 500" required>
                    </div>
                    <div>
                        <label>Observación del Proceso</label>
                        <input type="text" name="txtObservacion" class="form-control" placeholder="Ej: Producción completada sin novedades" required>
                    </div>
                </div>

                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary" style="margin-top: 10px;">Registrar Producción</button>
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
                <input type="number" name="txtBusqueda" class="form-control" placeholder="Buscar por código de producción..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoProduccion.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todas</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr>
                        <th>Cód. Producción</th>
                        <th>Fecha</th>
                        <th>Cód. Orden</th>
                        <th>Producto Elaborado</th>
                        <th>Cantidad Real</th>
                        <th>Observación</th>
                    </tr>
                    <?php foreach($listaProducciones as $prod): ?>
                        <tr>
                            <td><?= $prod[0] ?></td> <!-- codProduccion -->
                            <td><?= $prod[1] ?></td> <!-- fecProduccion -->
                            <td>Orden #<?= $prod[2] ?></td> <!-- Orden_Produccion_codOrProduccion -->
                            <td class="resaltado"><?= $prod[3] ?></td> <!-- nombre producto -->
                            <td><?= $prod[4] ?></td> <!-- cantidadElaborada -->
                            <td style="font-style: italic; color: #64748b;"><?= $prod[5] ?></td> <!-- observacion -->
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

function mostrarInfoOrden() {
    const cboOrden = document.getElementById("cboOrden");
    const boxDetalle = document.getElementById("boxDetalleOrden");
    const hddCodProd = document.getElementById("hddCodProd");
    
    const opcionSeleccionada = cboOrden.options[cboOrden.selectedIndex];
    
    if (opcionSeleccionada.value !== "") {
        const producto = opcionSeleccionada.getAttribute("data-producto");
        const cantidad = opcionSeleccionada.getAttribute("data-cantidad");
        const codProd = opcionSeleccionada.getAttribute("data-codprod");
        
        // Guardar el código del producto oculto para que PHP lo inserte en la BD
        hddCodProd.value = codProd;
        
        boxDetalle.innerHTML = `
            <h4>Detalle del Requerimiento:</h4>
            <p><strong>Producto a fabricar:</strong> <span class="resaltado">${producto}</span></p>
            <p><strong>Cantidad meta según Orden:</strong> ${cantidad} unidades</p>
        `;
    } else {
        hddCodProd.value = '';
        boxDetalle.innerHTML = '<p class="placeholder-text">Seleccione una orden para ver el producto a elaborar y su cantidad esperada...</p>';
    }
}
</script>
</body></html>