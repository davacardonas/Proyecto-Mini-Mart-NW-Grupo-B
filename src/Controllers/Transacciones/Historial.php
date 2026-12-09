<?php
namespace Controllers\Transacciones;

use Controllers\PrivateController;
use Dao\Transacciones\Transacciones;

/**
 * Historial Controller (Mis compras)
 * Muestra las compras del usuario que inició sesión.
 */
class Historial extends PrivateController
{
    public function run() :void
    {
        $usercod = \Utilities\Security::getUserId();
        $compras = Transacciones::getHistorialPorUsuario($usercod);

        $viewData = array(
            "compras"      => $compras,
            "hayCompras"   => count($compras) > 0,
            "totalCompras" => count($compras)
        );

        \Utilities\Site::addLink("public/css/historial.css");
        \Views\Renderer::render("transacciones/historial", $viewData);
    }
}