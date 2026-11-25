<?php
namespace Controllers;

/**
 * AcercaDe Controller
 * Mostrará la información del negocio.
 */
class AcercaDe extends PublicController
{
    public function run() :void
    {
        $viewData = array();
        \Views\Renderer::render("paginas/acercade", $viewData);
    }
}