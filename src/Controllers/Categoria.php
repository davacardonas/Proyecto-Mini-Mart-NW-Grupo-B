<?php
namespace Controllers;

/**
 * Categoria Controller
 * Muestra los productos de una categoría.
 */
class Categoria extends PublicController
{
    private $categorias = array(
        "abarrotes" => "Abarrotes",
        "licores"   => "Licores"
    );

    public function run() :void
    {
        $viewData = array(
            "categoriaNombre" => "",
            "categoriaValida" => false
        );

        $cat = isset($_GET["cat"]) ? strtolower(trim($_GET["cat"])) : "";

        // Solo se aceptan categorías conocidas
        if (isset($this->categorias[$cat])) {
            $viewData["categoriaNombre"] = $this->categorias[$cat];
            $viewData["categoriaValida"] = true;
        }

        \Views\Renderer::render("paginas/categoria", $viewData);
    }
}