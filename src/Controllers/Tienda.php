<?php
namespace Controllers;

/**
 * Tienda Controller
 * Mostrará todos los productos de la tienda en tarjetas.
 */
class Tienda extends PublicController
{
    public function run() :void
    {
        $viewData = array();
        \Views\Renderer::render("paginas/tienda", $viewData);
    }
}