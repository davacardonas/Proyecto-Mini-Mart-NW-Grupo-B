<?php
namespace Controllers;

use Dao\Productos\Productos;

/**
 * Muestra los productos de la tienda en tarjetas.
 */
class Tienda extends PublicController
{
    /**
     * Cantidad de productos a mostrar. 0 = todos.
     */
    private $limite = 0;

    public function run() :void
    {
        $productos = Productos::getProductos($this->limite);
        $productos = \Utilities\BusquedaProductos::filtrar($productos);

        // Aviso que dejó el carrito al agregar un producto
        $flash = isset($_SESSION["flashCarrito"]) ? $_SESSION["flashCarrito"] : "";
        unset($_SESSION["flashCarrito"]);

        $viewData = array(
            "productos"        => $productos,
            "hayProductos"     => count($productos) > 0,
            "cantidadMostrada" => count($productos),
            "totalProductos"   => Productos::getTotalProductos(),
            "volver"           => "index.php?page=Tienda",
            "flash"            => $flash,
            "hayFlash"         => $flash !== ""
        );

        \Views\Renderer::render("paginas/tienda", $viewData);
    }
}