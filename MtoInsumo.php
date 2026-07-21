<?php
include_once('conecta.php');
include_once('captura.php');
include_once('inicializador.php');

$mensajeRegistrar = "";
$mensajeActualizar = "";
$mensajeBusqueda = "";
$tabActiva = "tab-registrar"; 

// ==========================================
// 1. LÓGICA DE REGISTRO
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Registrar') {
    $tabActiva = "tab-registrar";
    $codigo = $_POST['txtCodigo'] ?? '';
    $nombre = $_POST['txtNombre'] ?? '';
    $categoria = $_POST['txtCategoria'] ?? '';
    $unidad = $_POST['txtUnidad'] ?? '';
    $catABC = $_POST['cboCategoriaABC'] ?? '';

    // Validación: Si no se llenan todos los campos
    if (empty($codigo) || empty($nombre) || empty($categoria) || empty($unidad) || empty($catABC)) {
        $mensajeRegistrar = "⚠️ Advertencia: Todos los campos son obligatorios. Por favor, complete el formulario.";
    } else {
        try {
            // El procedimiento requiere: codInsumo, nombre, categoria, unidadMedida, Categoria_ABC_codCategoria
            $sql = "CALL sp_RegistrarInsumo('$codigo', '$nombre', '$categoria', '$unidad', '$catABC')";
            mysqli_query($cn, $sql);
            $mensajeRegistrar = "Insumo registrado exitosamente.";
        } catch (mysqli_sql_exception $e) {
            // Validación: Código ya registrado
            if ($e->getCode() == 1062) {
                $mensajeRegistrar = "⚠️ Advertencia: El código de Insumo ingresado ($codigo) ya está siendo usado. Por favor, cámbielo por otro.";
            } else {
                $mensajeRegistrar = "Error interno: " . $e->getMessage();
            }
        }
    }
}

// ==========================================
// 2. LÓGICA DE ACTUALIZACIÓN
// ==========================================
if (isset($_POST['btnAccion']) && $_POST['btnAccion'] == 'Actualizar') {
    $tabActiva = "tab-actualizar";
    $codigo = $_POST['txtCodigo'] ?? '';
    $nombre = $_POST['txtNombre'] ?? '';
    $categoria = $_POST['txtCategoria'] ?? '';
    $unidad = $_POST['txtUnidad'] ?? '';
    $catABC = $_POST['cboCategoriaABC'] ?? '';
    
    if (empty($codigo) || empty($nombre) || empty($categoria) || empty($unidad) || empty($catABC)) {
        $mensajeActualizar = "⚠️ Advertencia: Todos los campos son obligatorios para actualizar.";
    } else {
        try {
            $rsCheck = mysqli_query($cn, "SELECT codInsumo FROM Insumo WHERE codInsumo = '$codigo'");
            
            if(mysqli_num_rows($rsCheck) > 0) {
                while(mysqli_next_result($cn)){;} 
                $sql = "CALL sp_ActualizarInsumo('$codigo', '$nombre', '$categoria', '$unidad', '$catABC')";
                mysqli_query($cn, $sql);
                $mensajeActualizar = "Insumo actualizado exitosamente.";
            } else {
                while(mysqli_next_result($cn)){;} 
                $mensajeActualizar = "⚠️ Advertencia: El código de Insumo ingresado ($codigo) no existe.";
            }
        } catch (mysqli_sql_exception $e) {
            $mensajeActualizar = "Error interno: " . $e->getMessage();
        }
    }
}

// ==========================================
// 3. LÓGICA DE BÚSQUEDA Y LISTADO
// ==========================================
$listaInsumos = [];

if (isset($_POST['btnBuscar'])) {
    $tabActiva = "tab-listado";
    $codBusqueda = $_POST['txtBusqueda'] ?? '';
    
    if (!empty($codBusqueda)) {
        try {
            $rsList = mysqli_query($cn, "CALL sp_BuscarInsumo('$codBusqueda')");
            if($rsList) { 
                while($row = mysqli_fetch_array($rsList)) { $listaInsumos[] = $row; }
                while(mysqli_next_result($cn)){;} 
            }
            if (count($listaInsumos) == 0) {
                $mensajeBusqueda = "⚠️ Advertencia: Insumo no encontrado en el sistema.";
            }
        } catch (Exception $e) {}
    }
} 

if (empty($listaInsumos) && empty($mensajeBusqueda)) {
    try {
        $rsList = mysqli_query($cn, "CALL sp_ListarInsumos()");
        if($rsList) { 
            while($row = mysqli_fetch_array($rsList)) { $listaInsumos[] = $row; }
            while(mysqli_next_result($cn)){;} 
        }
    } catch (Exception $e) {}
}

// Función auxiliar para mostrar la letra de la categoría en lugar del número
function obtenerLetraCategoria($num) {
    if ($num == 1) return 'A (Alta Rotación)';
    if ($num == 2) return 'B (Media Rotación)';
    if ($num == 3) return 'C (Baja Rotación)';
    return 'Desconocida';
}

include_once('header.php'); 
?>

<header class="topbar"><div class="topbar-title">Gestión de Insumos</div></header>

<main class="main-content">
    <div class="card">
        <div class="tabs">
            <button class="tab-link <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-registrar')">Registrar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-actualizar') ? 'active' : '' ?>" onclick="openTab(event, 'tab-actualizar')">Actualizar</button>
            <button class="tab-link <?= ($tabActiva == 'tab-listado') ? 'active' : '' ?>" onclick="openTab(event, 'tab-listado')">Listado y Búsqueda</button>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: REGISTRAR INSUMO             -->
        <!-- ===================================== -->
        <div id="tab-registrar" class="tab-content <?= ($tabActiva == 'tab-registrar') ? 'active' : '' ?>">
            <h3 class="form-title">Registrar Nuevo Insumo</h3>
            <form method="POST">
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Código del Insumo (Solo números)</label>
                        <input type="number" name="txtCodigo" class="form-control" placeholder="Ej. 1" required>
                    </div>
                    <div>
                        <label>Nombre del Insumo</label>
                        <input type="text" name="txtNombre" class="form-control" placeholder="Ej. Arroz" required>
                    </div>
                </div>

                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Categoría (Manual)</label>
                        <input type="text" name="txtCategoria" class="form-control" placeholder="Ej. Granos" required>
                    </div>
                    <div>
                        <label>Unidad de Medida</label>
                        <select name="txtUnidad" class="form-control" required>
                            <option value="">Seleccione...</option>
                            <option value="Kilogramos">Kilogramos</option>
                            <option value="Litros">Litros</option>
                            <option value="Gramos">Gramos</option>
                            <option value="Mililitros">Mililitros</option>
                            <option value="Unidades">Unidades</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label>Categoría ABC</label>
                    <select name="cboCategoriaABC" class="form-control" required>
                        <option value="">Seleccione...</option>
                        <option value="1">A (Representa el 80% del valor del inventario)</option>
                        <option value="2">B (Representa el 15% del valor del inventario)</option>
                        <option value="3">C (Representa el 5% del valor del inventario)</option>
                    </select>
                </div>

                <button type="submit" name="btnAccion" value="Registrar" class="btn-primary">Registrar Insumo</button>
            </form>

            <?php 
            if ($mensajeRegistrar != '') {
                $color_mensaje = (strpos($mensajeRegistrar, 'Advertencia') !== false || strpos($mensajeRegistrar, 'Error') !== false) ? '#ef4444' : '#1d4ed8';
                echo "<p style='color: $color_mensaje; margin-top:15px; font-weight:600; clear:both;'>$mensajeRegistrar</p>"; 
            }
            ?>
        </div>

        <!-- ===================================== -->
        <!-- PESTAÑA: ACTUALIZAR INSUMO            -->
        <!-- ===================================== -->
        <div id="tab-actualizar" class="tab-content <?= ($tabActiva == 'tab-actualizar') ? 'active' : '' ?>">
            <h3 class="form-title">Actualizar Insumo Existente</h3>
            <form method="POST">
                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Código del Insumo a Actualizar</label>
                        <input type="number" name="txtCodigo" class="form-control" placeholder="Ingrese el código existente" required>
                    </div>
                    <div>
                        <label>Nuevo Nombre</label>
                        <input type="text" name="txtNombre" class="form-control" placeholder="Ej. Arroz Extra" required>
                    </div>
                </div>

                <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <label>Nueva Categoría</label>
                        <input type="text" name="txtCategoria" class="form-control" placeholder="Ej. Granos" required>
                    </div>
                    <div>
                        <label>Nueva Unidad de Medida</label>
                        <select name="txtUnidad" class="form-control" required>
                            <option value="">Seleccione...</option>
                            <option value="Kilogramos">Kilogramos</option>
                            <option value="Litros">Litros</option>
                            <option value="Gramos">Gramos</option>
                            <option value="Mililitros">Mililitros</option>
                            <option value="Unidades">Unidades</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label>Nueva Categoría ABC</label>
                    <select name="cboCategoriaABC" class="form-control" required>
                        <option value="">Seleccione...</option>
                        <option value="1">A</option>
                        <option value="2">B</option>
                        <option value="3">C</option>
                    </select>
                </div>
                <button type="submit" name="btnAccion" value="Actualizar" class="btn-primary" style="background-color: #059669;">Actualizar Insumo</button>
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
                <input type="text" name="txtBusqueda" class="form-control" placeholder="Buscar por código o nombre..." style="max-width: 300px;" value="<?= $_POST['txtBusqueda'] ?? '' ?>">
                <button type="submit" name="btnBuscar" class="btn-primary">Buscar</button>
                <a href="MtoInsumo.php" class="btn-primary" style="background-color: #64748b; text-decoration: none; display: flex; align-items: center;">Mostrar Todos</a>
            </form>

            <?php if ($mensajeBusqueda != ''): ?>
                <p style='color: #ef4444; font-weight:600; margin-bottom:15px;'><?= $mensajeBusqueda ?></p>
            <?php else: ?>
                <table class="table-data">
                    <tr>
                        <th>Código</th>
                        <th>Nombre</th>
                        <th>Categoría</th>
                        <th>U. Medida</th>
                        <th>Categoría ABC</th>
                    </tr>
                    <?php foreach($listaInsumos as $ins): ?>
                        <tr>
                            <td><?= $ins[0] ?></td>
                            <td><?= $ins[1] ?></td>
                            <td><?= $ins[2] ?></td>
                            <td><?= $ins[3] ?></td>
                            <!-- Usamos la función auxiliar para que el número (1,2,3) se vea como A, B o C -->
                            <td>
                                <span style="font-weight: bold; color: #1d4ed8;">
                                    <?= obtenerLetraCategoria($ins[4]) ?>
                                </span>
                            </td>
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