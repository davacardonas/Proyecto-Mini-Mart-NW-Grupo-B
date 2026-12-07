<?php
namespace Controllers;

use Dao\Productos\Productos;

class DetalleProducto extends PublicController
{
    public function run(): void
    {
        $productId = filter_input(INPUT_GET, "productId", FILTER_VALIDATE_INT, [
            "options" => ["min_range" => 1]
        ]);

        $producto = [];

        if ($productId > 0) {
            foreach (Productos::getProductos(0) as $item) {
                if ((int) $item["productId"] === $productId) {
                    $producto = $item;
                    break;
                }
            }
        }

        if ($producto === []) {
            http_response_code(404);
        }

        $producto["hayProducto"] = isset($producto["productId"]);

        \Views\Renderer::render("paginas/detalleproducto", $producto);
    }
}