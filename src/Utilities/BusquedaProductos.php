<?php
namespace Utilities;

class BusquedaProductos
{
    public static function filtrar(array $productos): array
    {
        $busqueda = $_GET["q"] ?? "";
        $termino = is_string($busqueda) ? self::normalizar(trim($busqueda)) : "";

        if ($termino === "") {
            return $productos;
        }

        return array_values(array_filter($productos, function (array $producto) use ($termino) {
            return strpos(self::normalizar($producto["productName"]), $termino) !== false;
        }));
    }

    private static function normalizar(string $texto): string
    {
        return strtolower(strtr($texto, [
            "Á" => "a", "á" => "a",
            "É" => "e", "é" => "e",
            "Í" => "i", "í" => "i",
            "Ó" => "o", "ó" => "o",
            "Ú" => "u", "ú" => "u",
            "Ü" => "u", "ü" => "u"
        ]));
    }
}