<?php
namespace Dao\Mnt;

use Dao\Table;

/**
 * Mantenimiento de Categorías
 * Las categorías no se borran: se desactivan (categoriaEst = 'INA').
 * Al desactivar una categoría, sus productos dejan de mostrarse en la tienda,
 * porque las consultas del catálogo piden categoriaEst = 'ACT'.
 */
class Categorias extends Table
{

    public static function getCategorias($estado = "")
    {
        $sqlstr = "SELECT
                c.categoriaId,
                c.categoriaNombre,
                c.categoriaSlug,
                c.categoriaEst,
                LOWER(c.categoriaEst) AS estadoClase,
                IF(c.categoriaEst = 'ACT', 'Activa', 'Inactiva') AS estadoTexto,
                IF(c.categoriaEst = 'ACT', 1, 0) AS activa,
                COUNT(p.productId) AS totalProductos,
                COALESCE(SUM(p.productStatus = 'ACT'), 0) AS productosActivos
            FROM categorias c
            LEFT JOIN products p ON p.categoriaId = c.categoriaId";
        $params = array();
        if ($estado === "ACT" || $estado === "INA") {
            $sqlstr .= " WHERE c.categoriaEst = :estado";
            $params["estado"] = $estado;
        }
        $sqlstr .= " GROUP BY c.categoriaId ORDER BY c.categoriaNombre;";
        return self::obtenerRegistros($sqlstr, $params);
    }


    public static function getCategoriaById($categoriaId)
    {
        $sqlstr = "SELECT c.*,
                (SELECT COUNT(*) FROM products p
                  WHERE p.categoriaId = c.categoriaId AND p.productStatus = 'ACT') AS productosActivos
            FROM categorias c
            WHERE c.categoriaId = :categoriaId;";
        return self::obtenerUnRegistro($sqlstr, array("categoriaId" => intval($categoriaId)));
    }

    public static function existeValor($columna, $valor, $excluirId = 0)
    {
        if (!in_array($columna, array("categoriaNombre", "categoriaSlug"), true)) {
            return false;
        }
        $sqlstr = "SELECT COUNT(*) AS total FROM categorias
            WHERE $columna = :valor AND categoriaId <> :excluirId;";
        $registro = self::obtenerUnRegistro(
            $sqlstr,
            array("valor" => $valor, "excluirId" => intval($excluirId))
        );
        return $registro && intval($registro["total"]) > 0;
    }

    public static function insertar($nombre, $slug, $estado)
    {
        $sqlstr = "INSERT INTO categorias (categoriaNombre, categoriaSlug, categoriaEst)
            VALUES (:nombre, :slug, :estado);";
        return self::executeNonQuery(
            $sqlstr,
            array("nombre" => $nombre, "slug" => $slug, "estado" => $estado)
        );
    }

    public static function actualizar($categoriaId, $nombre, $estado)
    {
        $sqlstr = "UPDATE categorias SET categoriaNombre = :nombre, categoriaEst = :estado
            WHERE categoriaId = :categoriaId;";
        return self::executeNonQuery(
            $sqlstr,
            array("nombre" => $nombre, "estado" => $estado, "categoriaId" => intval($categoriaId))
        );
    }

    public static function desactivar($categoriaId)
    {
        $sqlstr = "UPDATE categorias SET categoriaEst = 'INA' WHERE categoriaId = :categoriaId;";
        return self::executeNonQuery($sqlstr, array("categoriaId" => intval($categoriaId)));
    }
}