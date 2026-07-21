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
    
    $codInforme = $_POST['txtCodigo'] ?? '';
    $fecha = $_POST['txtFecha'] ?? '';
    $codProduccion = $_POST['txtProduccion'] ?? '';

    // Validación de campos vacíos
    if (empty($codInforme) || empty($fecha) || empty($codProduccion)) {
        $mensajeRegistrar = "⚠️ Advertencia: Todos los campos son obligatorios. Asegúrese de seleccionar una producción.";
    } else {
        try {
            // CORRECCIÓN: Se agrega un 4to argumento ('Informe registrado') porque el SP espera 4 parámetros.
            // Si el orden en tu BD es diferente (ej. el estado va al final), MySQL lo procesará como la observación/estado.
            $sql = "CALL sp_RegistrarInformeOrdenProduccion('$codInforme', '$fecha', 'Informe registrado', '$codProduccion')";
            mysqli_query($cn, $sql);
            $mensajeRegistrar = "Informe de orden registrado exitosamente.";
        } catch (mysqli_sql_exception $e) {
            if ($e->getCode() == 1062) {
                $mensajeRegistrar = "⚠️ Advertencia: El código de Informe ingresado ($codInforme) ya está siendo usado. Por favor, cámbielo por otro.";
            } else {
                $mensajeRegistrar = "Error interno: " . $e->getMessage();
            }
        }
    }
}

// ==========================================
// 2. OBTENER PRODUCCIONES REALIZADAS (Para el combo)
// ==========================================
$listaProducciones = [];
try {
    $queryProd = "SELECT pp.codProduccion, pr.nombre, dpp.cantidadElaborada 
                  FROM Produccion_Productos pp 
                  INNER JOIN Detalle_Produccion_Producto dpp ON pp.codProduccion = dpp.Produccion_Productos_codProduccion 
                  INNER JOIN Producto pr ON dpp.Producto_codProd = pr.codProd 
                  ORDER BY pp.codProduccion DESC";
    $rsProd = mysqli_query($cn, $queryProd);
    if($rsProd) { 
        while($row = mysqli_fetch_array($rsProd)) { 
            $listaProducciones[$row[0]] = [
                'codProduccion' => $row[0],
                'producto' => $row[1],
                'cantidadReal' => $row[2]
            ];
        }
    }
} catch (Exception $e) {}

// ==========================================
// 3. LÓGICA DE BÚSQUEDA Y LISTADO
// ==========================================
$listaInformes = [];

if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $rsBusq = mysqli_query($cn, "CALL sp_BuscarInformeOrdenProduccion('$codBusqueda')");
            if($rsBusq) {
                while($row = mysqli_fetch_array($rsBusq)) { $listaInformes[] = $row; }
                while(mysqli_next_result($cn)){;}
            }
            if (count($listaInformes) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Código de Informe no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

if (empty($listaInformes) && empty($mensajeBusqueda)) {
    try {
        $rsList = mysqli_query($cn, "CALL sp_ListarInformesOrdenProduccion()");
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { $listaInformes[] = $row; }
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
    .resaltado { color: #1d4ed8; font-weight: bold; }
</style>

<header class="topbar"><div class="topbar-title">Registrar Informe de Orden</div></header>

<main class="main-content">
    <div class="card">
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR INFORME            -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Generar Informe de Producción Terminada</h3>
            <form method="POST">
                
                <!-- SECCIÓN: SELECCIÓN DE PRODUCCIÓN REALIZADA -->
                <div class="form-group">
                    <label>Registro de Producción a Informar</label>
                    <select name="txtProduccion" id="cboProduccion" class="form-control" onchange="mostrarConsumoInsumos()" required>
                        <option value="">Seleccione un registro de producción...</option>
                        <?php foreach($listaProducciones as $prod): ?>
                            <option value="<?= $prod['codProduccion'] ?>" 
                                    data-producto="<?= htmlspecialchars($prod['producto']) ?>" 
                                    data-cantidad="<?= $prod['cantidadReal'] ?>">
                                Prod #<?= $prod['codProduccion'] ?> - Se fabricó: <?= $prod['cantidadReal'] ?> uni. de <?= htmlspecialchars($prod['producto']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <!-- RECUADRO GRIS DE INSUMOS CONSUMIDOS -->
                <div class="info-box" id="boxConsumo">
                    <p class="placeholder-text">Seleccione una producción para ver el resumen y los insumos empleados...</p>
                </div>

                <!-- SECCIÓN: DATOS DEL INFORME -->
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Código del Informe (Solo números)</label>
                        <input type="number" name="txtCodigo" class="form-control" placeholder="Ej: 1" required>
                    </div>
                    <div>
                        <label>Fecha de Emisión del Informe</label>
                        <input type="date" name="txtFecha" class="form-control" required>
                    </div>
                </div>

                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary">Registrar Informe</button>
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
                <input type="number" name="txtBusqueda" class="form-control" placeholder="Buscar por código de informe..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoInforme.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todos</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr>
                        <th>Código Informe</th>
                        <th>Fecha</th>
                        <th>Cód. Producción</th>
                    </tr>
                    <?php 
                    if(count($listaInformes) > 0) {
                        foreach($listaInformes as $inf): ?>
                            <tr>
                                <td><?= $inf[0] ?></td> <!-- Índice 0: Código del Informe -->
                                <td><?= $inf[2] ?></td> <!-- CORRECCIÓN: Índice 2 es la Fecha -->
                                <td style="color: #1d4ed8; font-weight: 500;">Prod #<?= $inf[1] ?></td> <!-- CORRECCIÓN: Índice 1 es Cód Producción -->
                            </tr>
                        <?php endforeach; 
                    } else {
                        echo "<tr><td colspan='3' style='text-align:center; color:#64748b;'>No hay informes registrados aún.</td></tr>";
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

function mostrarConsumoInsumos() {
    const cboProduccion = document.getElementById("cboProduccion");
    const boxConsumo = document.getElementById("boxConsumo");
    
    const opcionSeleccionada = cboProduccion.options[cboProduccion.selectedIndex];
    
    if (opcionSeleccionada.value !== "") {
        const producto = opcionSeleccionada.getAttribute("data-producto");
        const cantidadReal = parseFloat(opcionSeleccionada.getAttribute("data-cantidad"));
        
        let html = `<h4>Resumen: Se fabricaron <span class="resaltado">${cantidadReal}</span> unidades de <span class="resaltado">${producto}</span></h4>`;
        html += `<p style="margin-bottom: 10px; font-size: 0.9rem; color: #475569;">Insumos totales empleados en esta producción:</p>`;
        
        if (recetas[producto]) {
            recetas[producto].forEach(item => {
                let total = (item.cant * cantidadReal).toFixed(2);
                total = parseFloat(total); 
                
                html += `
                    <div class="insumo-item">
                        <span><i class="fa-solid fa-check-circle" style="color: #059669; margin-right: 8px;"></i> ${item.insumo}</span>
                        <strong>${total} ${item.uni} consumidos</strong>
                    </div>`;
            });
            boxConsumo.innerHTML = html;
        } else {
            boxConsumo.innerHTML = html + `<p class="placeholder-text">⚠️ No hay datos de insumos configurados para calcular el consumo de este producto.</p>`;
        }
    } else {
        boxConsumo.innerHTML = '<p class="placeholder-text">Seleccione una producción para ver el resumen y los insumos empleados...</p>';
    }
}
</script>
</body></html>