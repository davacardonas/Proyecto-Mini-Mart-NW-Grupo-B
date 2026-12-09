<?php
namespace Controllers;

use Dao\Productos\Productos;

/**
 * Página de inicio de Mini Mart D' La Finca San José.
 * Muestra el hero, las categorías, las ofertas y productos destacados.
 */
class Index extends PublicController
{
    /** Cuántas tarjetas mostrar en cada sección del inicio */
    private $limiteOfertas = 4;
    private $limiteDestacados = 8;

    public function run() :void
    {
        \Utilities\Site::addLink("public/css/inicio.css");

        // Aviso que dejó el carrito al agregar un producto
        $flash = isset($_SESSION["flashCarrito"]) ? $_SESSION["flashCarrito"] : "";
        unset($_SESSION["flashCarrito"]);

        $viewData = array(
            "ofertas"         => array(),
            "hayOfertas"      => false,
            "destacados"      => array(),
            "hayDestacados"   => false,
            "totalProductos"  => 0,
            "totalAbarrotes"  => 0,
            "totalLicores"    => 0,
            "totalOfertas"    => 0,
            "volver"          => "index.php?page=Index",
            "flash"           => $flash,
            "hayFlash"        => $flash !== ""
        );

        // Si la base de datos falla, el inicio igual se muestra (sin productos).
        try {
            $ofertas    = Productos::getOfertas($this->limiteOfertas);
            $destacados = Productos::getDestacados($this->limiteDestacados);

            $viewData["ofertas"]        = $ofertas;
            $viewData["hayOfertas"]     = count($ofertas) > 0;
            $viewData["destacados"]     = $destacados;
            $viewData["hayDestacados"]  = count($destacados) > 0;
            $viewData["totalProductos"] = Productos::getTotalProductos();
            $viewData["totalAbarrotes"] = Productos::getTotalProductos("abarrotes");
            $viewData["totalLicores"]   = Productos::getTotalProductos("licores");
            $viewData["totalOfertas"]   = count(Productos::getOfertas(0));
        } catch (\Throwable $ex) {
            error_log("Index: " . $ex->getMessage());
        }

        \Views\Renderer::render("index", $viewData);
    }
}
