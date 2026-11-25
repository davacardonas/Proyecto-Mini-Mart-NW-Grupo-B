<?php
namespace Controllers;

/**
 * Carrito Controller
 * Mostrará los productos agregados al carrito de compras.
 */
class Carrito extends PublicController
{
    public function run() :void
    {
        $viewData = array();
        \Views\Renderer::render("paginas/carrito", $viewData);
    }
}