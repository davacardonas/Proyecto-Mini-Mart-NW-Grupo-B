<?php
namespace Controllers;

/**
 * Ofertas Controller
 * Mostrará los productos en oferta en tarjetas.
 */
class Ofertas extends PublicController
{
    public function run() :void
    {
        $viewData = array();
        \Views\Renderer::render("paginas/ofertas", $viewData);
    }
}