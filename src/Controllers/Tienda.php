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

        $viewData = array(
            "productos"        => $productos,
            "hayProductos"     => count($productos) > 0,
            "cantidadMostrada" => count($productos),
            "totalProductos"   => Productos::getTotalProductos()
        );

        \Views\Renderer::render("paginas/tienda", $viewData);
    }
}