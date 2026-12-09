<?php
namespace Dao\Productos;

use Dao\Table;

/**
 * Productos DAO
 * Cada producto devuelve:
 *  - productImgUrl : ruta de la imagen o la imagen "sin-imagen.svg"
 *  - precioFinal   : precio a cobrar (con oferta si tiene una vigente), con formato 1,234.56
 *  - precioNormal  : precio sin oferta, con formato
 *  - enOferta      : 1 si tiene oferta vigente, 0 si no
 *  - descuento     : porcentaje de descuento (solo si enOferta = 1)
 *  - hayStock      : 1 si hay existencias, 0 si está agotado
 */
class Productos extends Table
{
    /**
     * Parte común de las consultas de productos.
     * La subconsulta "o" trae el menor precio de oferta vigente de cada producto.
     */
    private static function _sqlBase()
    {
        return "SELECT
                p.productId,
                p.productSku,
                p.productName,
                p.productStock,
                c.categoriaNombre,
                c.categoriaSlug,
                COALESCE(NULLIF(p.productImgUrl, ''), 'public/imgs/productos/sin-imagen.svg') AS productImgUrl,
                FORMAT(p.productPrice, 2) AS precioNormal,
                FORMAT(COALESCE(o.ofertaPrecio, p.productPrice), 2) AS precioFinal,
                IF(o.ofertaPrecio IS NULL, 0, 1) AS enOferta,
                ROUND(100 - (o.ofertaPrecio * 100 / NULLIF(p.productPrice, 0)), 0) AS descuento,
                IF(p.productStock > 0, 1, 0) AS hayStock
            FROM products p
            INNER JOIN categorias c ON c.categoriaId = p.categoriaId
            LEFT JOIN (
                SELECT productId, MIN(ofertaPrecio) AS ofertaPrecio
                FROM ofertas
                WHERE ofertaEst = 'ACT' AND NOW() BETWEEN ofertaInicio AND ofertaFin
                GROUP BY productId
            ) o ON o.productId = p.productId
            WHERE p.productStatus = 'ACT' AND c.categoriaEst = 'ACT'";
    }

    private static function _orden()
    {
        return " ORDER BY (p.productImgUrl IS NULL OR p.productImgUrl = ''), p.productName";
    }


    public static function getProductos(int $limite = 0)
    {
        $sqlstr = self::_sqlBase() . " " . self::_orden();
        $params = array();
        if ($limite > 0) {
            $sqlstr .= " LIMIT :limite";
            $params["limite"] = $limite;
        }
        return self::obtenerRegistros($sqlstr, $params);
    }

    /**
     * Productos activos de una categoría (página Categoría).
     * @param string $slug   Slug de la categoría, ej. "abarrotes"
     * @param int    $limite Cantidad máxima de productos. 0 = todos.
     */
    public static function getProductosPorCategoria(string $slug, int $limite = 0)
    {
        $sqlstr = self::_sqlBase() . " AND c.categoriaSlug = :slug " . self::_orden();
        $params = array("slug" => $slug);
        if ($limite > 0) {
            $sqlstr .= " LIMIT :limite";
            $params["limite"] = $limite;
        }
        return self::obtenerRegistros($sqlstr, $params);
    }

    public static function getTotalProductos(string $slug = "")
    {
        $sqlstr = "SELECT COUNT(*) AS total
            FROM products p
            INNER JOIN categorias c ON c.categoriaId = p.categoriaId
            WHERE p.productStatus = 'ACT' AND c.categoriaEst = 'ACT'";
        $params = array();
        if ($slug !== "") {
            $sqlstr .= " AND c.categoriaSlug = :slug";
            $params["slug"] = $slug;
        }
        $registro = self::obtenerUnRegistro($sqlstr, $params);
        return $registro ? intval($registro["total"]) : 0;
    }

    /**
     * Busca una categoría activa por su slug.
     */
    public static function getCategoriaPorSlug(string $slug)
    {
        $sqlstr = "SELECT categoriaId, categoriaNombre, categoriaSlug
            FROM categorias
            WHERE categoriaSlug = :slug AND categoriaEst = 'ACT';";
        return self::obtenerUnRegistro($sqlstr, array("slug" => $slug));
    }

    /**
     * Productos que están en oferta vigente (el mayor descuento primero).
     * @param int $limite Cantidad máxima de productos. 0 = todos.
     */
    public static function getOfertas(int $limite = 0)
    {
        $sqlstr = self::_sqlBase() . " AND o.ofertaPrecio IS NOT NULL
            ORDER BY (p.productImgUrl IS NULL OR p.productImgUrl = ''), descuento DESC, p.productName";
        $params = array();
        if ($limite > 0) {
            $sqlstr .= " LIMIT :limite";
            $params["limite"] = $limite;
        }
        return self::obtenerRegistros($sqlstr, $params);
    }

    /**
     * Productos destacados para el inicio: con foto y con existencias,
     * en un orden distinto cada vez para que el inicio se vea renovado.
     * @param int $limite Cantidad máxima de productos.
     */
    public static function getDestacados(int $limite = 8)
    {
        $sqlstr = self::_sqlBase() . " AND p.productStock > 0
            AND p.productImgUrl IS NOT NULL AND p.productImgUrl <> ''
            ORDER BY RAND() LIMIT :limite";
        return self::obtenerRegistros($sqlstr, array("limite" => $limite));
    }
}
