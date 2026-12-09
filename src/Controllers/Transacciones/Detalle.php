<?php
namespace Controllers\Transacciones;

use Controllers\PrivateController;
use Dao\Transacciones\Transacciones;

/**
 * Detalle Controller
 * Muestra una compra con sus productos y los datos del pago en PayPal.
 * Un cliente solo puede ver sus propias compras.
 * El administrador puede ver cualquier compra.
 */
class Detalle extends PrivateController
{
    public function run() :void
    {
        $usercod = \Utilities\Security::getUserId();
        $esAdmin = \Utilities\Security::isInRol($usercod, "ADMIN");

        $orderId = filter_input(INPUT_GET, "orderId", FILTER_VALIDATE_INT, array(
            "options" => array("min_range" => 1)
        ));

        $orden = false;
        if ($orderId) {
            // null = sin filtro por usuario (solo para el administrador)
            $orden = Transacciones::getOrden($orderId, $esAdmin ? null : $usercod);
        }

        if (!$orden) {
            http_response_code(404);
            $viewData = array("hayOrden" => false, "esAdmin" => $esAdmin);
        } else {
            $productos = Transacciones::getDetalle($orderId);
            $viewData = $orden;
            $viewData["hayOrden"] = true;
            $viewData["esAdmin"] = $esAdmin;
            $viewData["productos"] = $productos;
        }

        \Utilities\Site::addLink("public/css/historial.css");
        \Views\Renderer::render("transacciones/detalle", $viewData);
    }
}