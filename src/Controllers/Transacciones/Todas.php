<?php
namespace Controllers\Transacciones;

use Controllers\PrivateController;
use Dao\Transacciones\Transacciones;

/**
 * Todas Controller (solo administrador)
 * Muestra las compras de todos los usuarios, con filtro por estado.
 * Solo el rol ADMIN tiene la función Controllers\Transacciones\Todas;
 */
class Todas extends PrivateController
{
    public function run() :void
    {
        $estado = isset($_GET["estado"]) ? strtoupper(trim($_GET["estado"])) : "";
        if (!in_array($estado, array("PAG", "CAN", "ERR"), true)) {
            $estado = "";
        }

        $compras = Transacciones::getTodas($estado);
        $resumen = Transacciones::getResumenVentas();

        $viewData = array(
            "compras"       => $compras,
            "hayCompras"    => count($compras) > 0,
            "totalCompras"  => count($compras),
            "ventasPagadas" => $resumen ? $resumen["cantidad"] : 0,
            "montoVendido"  => $resumen ? $resumen["total"] : "0.00",
            // Para marcar la opción elegida en el filtro
            "selTodos"      => $estado === "" ? "selected" : "",
            "selPAG"        => $estado === "PAG" ? "selected" : "",
            "selCAN"        => $estado === "CAN" ? "selected" : "",
            "selERR"        => $estado === "ERR" ? "selected" : ""
        );

        \Utilities\Site::addLink("public/css/historial.css");
        \Views\Renderer::render("transacciones/todas", $viewData);
    }
}