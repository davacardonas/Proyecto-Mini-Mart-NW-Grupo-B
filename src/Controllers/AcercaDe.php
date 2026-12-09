<?php
namespace Controllers;

/**
 * AcercaDe Controller
 * Información del negocio: quiénes somos, qué ofrecemos y cómo llegar.
 */
class AcercaDe extends PublicController
{
    public function run() :void
    {
        \Utilities\Site::addLink("public/css/inicio.css");
        \Utilities\Site::addLink("public/css/acercade.css");

        $viewData = array(
            "anioApertura"  => 2015,
            "aniosServicio" => intval(date("Y")) - 2015
        );
        \Views\Renderer::render("paginas/acercade", $viewData);
    }
}
