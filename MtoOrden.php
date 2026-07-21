<?php
include_once('conecta.php');
include_once('captura.php');
include_once('inicializador.php');

$mensajeRegistrar = "";
$mensajeBusqueda = "";
$tabActiva = "tab-registrar"; 

// ==========================================
// 1. SIMULACIÓN DE PEDIDOS DEL CLIENTE
// ==========================================
// Asignamos 'codProd' reales basándonos en los 5 productos que tienes en tu BD
$pedidosCliente = [
    ['id' => 'PED-1001', 'cliente' => 'Colegio San Juan', 'tipo' => 'Producto', 'codProd' => 1, 'contenido' => 'Galleta Integral', 'cantidad' => 500],
    ['id' => 'PED-1002', 'cliente' => 'Gimnasio FitLife', 'tipo' => 'Producto', 'codProd' => 3, 'contenido' => 'Barra Energética', 'cantidad' => 250],
    ['id' => 'PED-1003', 'cliente' => 'Cafetería Central', 'tipo' => 'Producto', 'codProd' => 2, 'contenido' => 'Jugo de Naranja', 'cantidad' => 100],
    ['id' => 'PED-1004', 'cliente' => 'Evento Corporativo', 'tipo' => 'Producto', 'codProd' => 4, 'contenido' => 'Yogur Natural', 'cantidad' => 150],
    ['id' => 'PED-1005', 'cliente' => 'Fiesta & Eventos', 'tipo' => 'Producto', 'codProd' => 5, 'contenido' => 'Granola Premium', 'cantidad' => 80]
];

// ==========================================
// 2. LÓGICA DE REGISTRO
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Registrar') {
    $tabActiva = "tab-registrar";
    $codOrden = getCodigo();
    $fecha = getFecha();
    
    // Capturamos los datos ocultos del pedido seleccionado
    $codProd = $_POST['hddCodProd'] ?? '';
    $cantidadProd = $_POST['hddCantidad'] ?? '';
    
    try {
        // 1. Guardar Cabecera de la Orden
        $sqlCabecera = "CALL sp_RegistrarOrdenProduccion('$codOrden', '$fecha')";
        mysqli_query($cn, $sqlCabecera);
        
        // 2. Guardar el Detalle (Contenido y Cantidad)
        if (!empty($codProd) && !empty($cantidadProd)) {
            // El SP requiere: Producto_codProd, Orden_Produccion_codOrProduccion, cantidad
            $sqlDetalle = "CALL sp_RegistrarDetalleOrdenProduccion('$codProd', '$codOrden', '$cantidadProd')";
            mysqli_query($cn, $sqlDetalle);
        }
        
        $mensajeRegistrar = "Orden de producción registrada exitosamente.";
    } catch (mysqli_sql_exception $e) {
        if ($e->getCode() == 1062) {
            $mensajeRegistrar = "⚠️ Advertencia: El código de Orden ingresado ($codOrden) ya está siendo usado. Por favor, cámbielo por otro.";
        } else {
            $mensajeRegistrar = "Error interno: " . $e->getMessage();
        }
    }
}

// ==========================================
// 3. LÓGICA DE BÚSQUEDA Y LISTADO
// ==========================================
$listaOrdenes = []; // Usaremos un arreglo asociativo: $listaOrdenes[CodigoOrden] = [datos...]

// Si el usuario busca un código específico
if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $rsBusq = mysqli_query($cn, "CALL sp_BuscarOrdenProduccion('$codBusqueda')");
            if($rsBusq) {
                while($row = mysqli_fetch_array($rsBusq)) {
                    // row[0] = codOrProduccion, row[1] = fecRegistro
                    $listaOrdenes[$row[0]] = ['fecha' => $row[1], 'contenido' => 'Sin detalle', 'cantidad' => '-'];
                }
                while(mysqli_next_result($cn)){;} 
            }
            if (count($listaOrdenes) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Código de Orden no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

// Si no hay búsqueda, mostramos todos
if (empty($listaOrdenes) && empty($mensajeBusqueda)) {
    try {
        $rsList = mysqli_query($cn, "CALL sp_ListarOrdenesProduccion()");
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { 
                $listaOrdenes[$row[0]] = ['fecha' => $row[1], 'contenido' => 'Sin detalle', 'cantidad' => '-']; 
            }
            while(mysqli_next_result($cn)){;} 
        }
    } catch (Exception $e) {}
}

// Finalmente, unimos la información de las órdenes con sus detalles
if (count($listaOrdenes) > 0) {
    try {
        // sp_ListarDetalleOrdenProduccion trae: CodigoOrden, CodigoProducto, Producto, descripcion, uMedida, cantidad
        $rsDet = mysqli_query($cn, "CALL sp_ListarDetalleOrdenProduccion()");
        if($rsDet) {
            while($r = mysqli_fetch_array($rsDet)) {
                $codOrd = $r[0]; 
                if (isset($listaOrdenes[$codOrd])) {
                    $listaOrdenes[$codOrd]['contenido'] = $r[2]; // Nombre del Producto
                    $listaOrdenes[$codOrd]['cantidad'] = $r[5];  // Cantidad Elaborada
                }
            }
            while(mysqli_next_result($cn)){;}
        }
    } catch (Exception $e) {}
}

include_once('header.php'); 
?>

<style>
    .info-box { background-color: #f8fafc; border: 1px solid #e2e8f0; border-radius: 8px; padding: 15px 20px; margin-bottom: 20px; color: #334155; font-size: 0.95rem; }
    .info-box p { margin: 5px 0; }
    .info-box strong { font-weight: 600; color: #0f172a; }
    .placeholder-text { color: #94a3b8; font-style: italic; }
</style>

<header class="topbar"><div class="topbar-title">Registrar Orden de Producción</div></header>

<main class="main-content">
    <div class="card">
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR ORDEN              -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Registrar Orden de Producción</h3>
            <form method="POST">
                
                <!-- Campos ocultos para enviar a PHP lo que elija JS -->
                <input type="hidden" name="hddCodProd" id="hddCodProd">
                <input type="hidden" name="hddCantidad" id="hddCantidad">

                <!-- SECCIÓN: PEDIDO DEL CLIENTE -->
                <div class="form-group">
                    <label>Pedido del cliente</label>
                    <select name="txtPedido" id="cboPedido" class="form-control" onchange="mostrarInfoPedido()" required>
                        <option value="">Seleccione el pedido...</option>
                        <?php foreach($pedidosCliente as $pedido): ?>
                            <option value="<?= $pedido['id'] ?>" 
                                    data-codprod="<?= $pedido['codProd'] ?>"
                                    data-contenido="<?= $pedido['contenido'] ?> (<?= $pedido['tipo'] ?>)" 
                                    data-cantidad="<?= $pedido['cantidad'] ?>">
                                <?= $pedido['id'] ?> - <?= $pedido['cliente'] ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <!-- RECUADRO GRIS DE INFORMACIÓN -->
                <div class="info-box" id="boxDetallePedido">
                    <p class="placeholder-text">Seleccione un pedido para ver su contenido y cantidad...</p>
                </div>

                <!-- SECCIÓN: DATOS DE LA ORDEN -->
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Código de Orden (Solo números)</label>
                        <input type="number" name="txtCodigo" class="form-control" placeholder="Ej: 6" required>
                    </div>
                    <div>
                        <label>Fecha</label>
                        <input type="date" name="txtFecha" class="form-control" required>
                    </div>
                </div>

                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary">Registrar Orden</button>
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
                <input type="number" name="txtBusqueda" class="form-control" placeholder="Buscar por código de orden..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoOrden.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todas</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr>
                        <th>Código Orden</th>
                        <th>Fecha de Registro</th>
                        <th>Contenido Vinculado</th>
                        <th>Cantidad a Producir</th>
                    </tr>
                    <?php foreach($listaOrdenes as $codigo => $datos): ?>
                        <tr>
                            <td><?= $codigo ?></td>
                            <td><?= $datos['fecha'] ?></td>
                            <td style="color: #1d4ed8; font-weight: 500;"><?= $datos['contenido'] ?></td>
                            <td><?= $datos['cantidad'] ?></td>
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

function mostrarInfoPedido() {
    const cboPedido = document.getElementById("cboPedido");
    const boxDetalle = document.getElementById("boxDetallePedido");
    const hddCodProd = document.getElementById("hddCodProd");
    const hddCantidad = document.getElementById("hddCantidad");
    
    const opcionSeleccionada = cboPedido.options[cboPedido.selectedIndex];
    
    if (opcionSeleccionada.value !== "") {
        const contenido = opcionSeleccionada.getAttribute("data-contenido");
        const cantidad = opcionSeleccionada.getAttribute("data-cantidad");
        const codProd = opcionSeleccionada.getAttribute("data-codprod");
        
        // Asignamos valores a los inputs ocultos para que PHP los capture
        hddCodProd.value = codProd;
        hddCantidad.value = cantidad;
        
        boxDetalle.innerHTML = `
            <p><strong>Contenido:</strong> ${contenido}</p>
            <p><strong>Cantidad:</strong> ${cantidad} unidades</p>
        `;
    } else {
        hddCodProd.value = '';
        hddCantidad.value = '';
        boxDetalle.innerHTML = '<p class="placeholder-text">Seleccione un pedido para ver su contenido y cantidad...</p>';
    }
}
</script>
</body></html>