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
    $codSolicitud = $_POST['txtCodigo'] ?? '';
    $fecha = $_POST['txtFecha'] ?? '';
    $codOrden = $_POST['txtOrden'] ?? '';
    
    if (empty($codSolicitud) || empty($fecha) || empty($codOrden)) {
        $mensajeRegistrar = "⚠️ Advertencia: Todos los campos son obligatorios.";
    } else {
        try {
            $sql = "CALL sp_RegistrarSolicitudInsumos('$codSolicitud', '$fecha', '$codOrden')";
            mysqli_query($cn, $sql);
            $mensajeRegistrar = "Solicitud de insumos registrada exitosamente.";
        } catch (mysqli_sql_exception $e) {
            if ($e->getCode() == 1062) {
                $mensajeRegistrar = "⚠️ Advertencia: El código de solicitud ingresado ($codSolicitud) ya está siendo usado. Por favor, cámbielo por otro.";
            } else {
                $mensajeRegistrar = "Error interno: " . $e->getMessage();
            }
        }
    }
}

// ==========================================
// 2. OBTENER ÓRDENES PARA EL DESPLEGABLE (CORREGIDO)
// ==========================================
$listaOrdenes = [];
try {
    $rsOrd = mysqli_query($cn, "CALL sp_ListarDetalleOrdenProduccion()");
    if($rsOrd) { 
        while($row = mysqli_fetch_array($rsOrd)) { 
            $codOrd = $row[0];
            // Almacenamos usando el código de orden como llave del arreglo.
            // Esto elimina los duplicados y deja exactamente el mismo producto 
            // que se muestra en el listado de MtoOrden.php
            $listaOrdenes[$codOrd] = [
                'codOrden' => $row[0],
                'producto' => $row[2],
                'cantidad' => $row[5]
            ];
        }
        while(mysqli_next_result($cn)){;} 
    }
} catch (Exception $e) {}

// ==========================================
// 3. LÓGICA DE BÚSQUEDA Y LISTADO
// ==========================================
$listaSolicitudes = [];

if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $queryBusqueda = "SELECT si.codSoInsumo, si.fecSolicitud, op.codOrProduccion 
                              FROM Solicitud_Insumo si 
                              INNER JOIN Orden_Produccion op ON si.Orden_Produccion_codOrProduccion = op.codOrProduccion 
                              WHERE si.codSoInsumo = '$codBusqueda'";
            $rsBusq = mysqli_query($cn, $queryBusqueda);
            if($rsBusq) {
                while($row = mysqli_fetch_array($rsBusq)) { $listaSolicitudes[] = $row; }
            }
            if (count($listaSolicitudes) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Código de Solicitud no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

if (empty($listaSolicitudes) && empty($mensajeBusqueda)) {
    try {
        $rsList = mysqli_query($cn, "CALL sp_ListarSolicitudesInsumos()");
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { $listaSolicitudes[] = $row; }
            while(mysqli_next_result($cn)){;} 
        }
    } catch (Exception $e) {}
}

include_once('header.php'); 
?>

<style>
    .info-box { background-color: #f8fafc; border: 1px solid #e2e8f0; border-radius: 8px; padding: 15px 20px; margin-bottom: 20px; color: #334155; font-size: 0.95rem; }
    .info-box h4 { margin: 0 0 10px 0; color: #0f172a; font-size: 1rem; border-bottom: 1px solid #cbd5e1; padding-bottom: 5px;}
    .insumo-item { display: flex; justify-content: space-between; padding: 5px 0; border-bottom: 1px dashed #e2e8f0; font-size: 0.9rem;}
    .insumo-item:last-child { border-bottom: none; }
    .placeholder-text { color: #94a3b8; font-style: italic; margin: 0; }
</style>

<header class="topbar"><div class="topbar-title">Registrar Solicitud de Insumos</div></header>

<main class="main-content">
    <div class="card">
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR SOLICITUD          -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Solicitud de Insumos a Almacén</h3>
            <form method="POST">
                
                <!-- SECCIÓN: ORDEN DE PRODUCCIÓN -->
                <div class="form-group">
                    <label>Orden de Producción Vinculada</label>
                    <select name="txtOrden" id="cboOrden" class="form-control" onchange="mostrarInsumos()" required>
                        <option value="">Seleccione una orden registrada...</option>
                        <?php foreach($listaOrdenes as $ord): ?>
                            <!-- Mostramos los datos filtrados y agrupados -->
                            <option value="<?= $ord['codOrden'] ?>" 
                                    data-producto="<?= htmlspecialchars($ord['producto']) ?>" 
                                    data-cantidad="<?= $ord['cantidad'] ?>">
                                Orden #<?= $ord['codOrden'] ?> - Fabricar: <?= $ord['cantidad'] ?> uni. de <?= htmlspecialchars($ord['producto']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <!-- RECUADRO GRIS DE INSUMOS REQUERIDOS -->
                <div class="info-box" id="boxInsumos">
                    <p class="placeholder-text">Seleccione una orden de producción para calcular los insumos requeridos...</p>
                </div>

                <!-- SECCIÓN: DATOS DE LA SOLICITUD -->
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Código de Solicitud (Solo números)</label>
                        <input type="number" name="txtCodigo" class="form-control" placeholder="Ej: 1" required>
                    </div>
                    <div>
                        <label>Fecha de Solicitud</label>
                        <input type="date" name="txtFecha" class="form-control" required>
                    </div>
                </div>

                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary">Registrar Solicitud</button>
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
                <input type="number" name="txtBusqueda" class="form-control" placeholder="Buscar por código de solicitud..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoInsumos.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todas</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr>
                        <th>Código Solicitud</th>
                        <th>Fecha de Solicitud</th>
                        <th>Orden de Producción</th>
                    </tr>
                    <?php foreach($listaSolicitudes as $sol): ?>
                        <tr>
                            <td><?= $sol[0] ?></td>
                            <td><?= $sol[1] ?></td>
                            <td style="color: #1d4ed8; font-weight: 500;">Orden #<?= $sol[2] ?></td>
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

const recetas = {
    "Galleta Integral": [
        {insumo: "Harina de Trigo", cant: 0.05, uni: "Kilogramos"}, 
        {insumo: "Azúcar", cant: 0.02, uni: "Kilogramos"}, 
        {insumo: "Mantequilla sin sal", cant: 0.01, uni: "Kilogramos"},
        {insumo: "Huevos", cant: 0.1, uni: "Unidades"}
    ],
    "Jugo de Naranja": [
        {insumo: "Naranjas de jugo", cant: 0.3, uni: "Kilogramos"}, 
        {insumo: "Azúcar", cant: 0.01, uni: "Kilogramos"}
    ],
    "Barra Energética": [
        {insumo: "Avena en hojuelas", cant: 0.04, uni: "Kilogramos"}, 
        {insumo: "Miel de abeja", cant: 0.02, uni: "Litros"}, 
        {insumo: "Almendras peladas", cant: 0.01, uni: "Kilogramos"}
    ],
    "Yogurt griego": [
        {insumo: "Leche entera fresca", cant: 0.2, uni: "Litros"}, 
        {insumo: "Azúcar", cant: 0.01, uni: "Kilogramos"}
    ],
    "Granola Premium": [
        {insumo: "Avena en hojuelas", cant: 0.4, uni: "Kilogramos"}, 
        {insumo: "Miel de abeja", cant: 0.1, uni: "Litros"}, 
        {insumo: "Pasas morenas", cant: 0.1, uni: "Kilogramos"}, 
        {insumo: "Almendras peladas", cant: 0.1, uni: "Kilogramos"}
    ]
};

function mostrarInsumos() {
    const cboOrden = document.getElementById("cboOrden");
    const boxInsumos = document.getElementById("boxInsumos");
    
    const opcionSeleccionada = cboOrden.options[cboOrden.selectedIndex];
    
    if (opcionSeleccionada.value !== "") {
        const producto = opcionSeleccionada.getAttribute("data-producto");
        const cantidad = parseFloat(opcionSeleccionada.getAttribute("data-cantidad"));
        
        if (recetas[producto]) {
            let html = `<h4>Insumos requeridos para ${cantidad} unid. de ${producto}:</h4>`;
            
            recetas[producto].forEach(item => {
                let total = (item.cant * cantidad).toFixed(2);
                total = parseFloat(total); 
                
                html += `
                    <div class="insumo-item">
                        <span><i class="fa-solid fa-box" style="color: #64748b; margin-right: 8px;"></i> ${item.insumo}</span>
                        <strong>${total} ${item.uni}</strong>
                    </div>`;
            });
            boxInsumos.innerHTML = html;
        } else {
            boxInsumos.innerHTML = `<p class="placeholder-text">⚠️ No hay receta configurada para ${producto}. Se requiere evaluación manual.</p>`;
        }
    } else {
        boxInsumos.innerHTML = '<p class="placeholder-text">Seleccione una orden de producción para calcular los insumos requeridos...</p>';
    }
}
</script>
</body></html>