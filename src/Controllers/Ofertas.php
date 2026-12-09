<?php
namespace Controllers;

use Dao\Productos\Productos;

/**
 * Ofertas Controller
 * Muestra en tarjetas los productos que tienen una oferta vigente.
 */
class Ofertas extends PublicController
{
    public function run() :void
    {
        \Utilities\Site::addLink("public/css/inicio.css");
        \Utilities\Site::addLink("public/css/ofertas.css");

        // Aviso que dejó el carrito al agregar un producto
        $flash = isset($_SESSION["flashCarrito"]) ? $_SESSION["flashCarrito"] : "";
        unset($_SESSION["flashCarrito"]);

        $ofertas = array();
        try {
            $ofertas = Productos::getOfertas(0);
        } catch (\Throwable $ex) {
            error_log("Ofertas: " . $ex->getMessage());
        }

        $viewData = array(
            "productos"        => $ofertas,
            "hayProductos"     => count($ofertas) > 0,
            "cantidadOfertas"  => count($ofertas),
            "volver"           => "index.php?page=Ofertas",
            "flash"            => $flash,
            "hayFlash"         => $flash !== ""
        );

        \Views\Renderer::render("paginas/ofertas", $viewData);
    }
}
