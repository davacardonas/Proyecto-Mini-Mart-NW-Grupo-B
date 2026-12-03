<?php
namespace Controllers;

use Dao\Productos\Productos;

/**
 * Muestra los productos de una categoría en tarjetas.
 */
class Categoria extends PublicController
{

    private $limite = 0;

    public function run() :void
    {
        // Aviso que dejó el carrito al agregar un producto
        $flash = isset($_SESSION["flashCarrito"]) ? $_SESSION["flashCarrito"] : "";
        unset($_SESSION["flashCarrito"]);

        $viewData = array(
            "categoriaValida"  => false,
            "categoriaNombre"  => "",
            "productos"        => array(),
            "hayProductos"     => false,
            "cantidadMostrada" => 0,
            "totalProductos"   => 0,
            "volver"           => "index.php?page=Categoria",
            "flash"            => $flash,
            "hayFlash"         => $flash !== ""
        );

        $slug = isset($_GET["cat"]) ? strtolower(trim($_GET["cat"])) : "";

        // La categoría debe existir en la tabla categorias
        $categoria = Productos::getCategoriaPorSlug($slug);

        if ($categoria) {
            $productos = Productos::getProductosPorCategoria($slug, $this->limite);

            $viewData["categoriaValida"]  = true;
            $viewData["categoriaNombre"]  = $categoria["categoriaNombre"];
            $viewData["productos"]        = $productos;
            $viewData["hayProductos"]     = count($productos) > 0;
            $viewData["cantidadMostrada"] = count($productos);
            $viewData["totalProductos"]   = Productos::getTotalProductos($slug);
            $viewData["volver"]           = "index.php?page=Categoria&cat=" . rawurlencode($slug);
        }

        \Views\Renderer::render("paginas/categoria", $viewData);
    }
}