<?php
namespace Dao\Mnt;

use Dao\Table;

/**
 * Mantenimiento de Productos (solo admin)
 * Lista con filtros y paginación, y operaciones de crear, editar y desactivaf.
 * Los productos no se borran: se desactivan (productStatus = 'INA'),
 */
class Productos extends Table
{

    private static function _where($buscar, $categoria, $estado, &$params)
    {
        $where = " WHERE 1 = 1";
        if ($buscar !== "") {
            $where .= " AND (p.productName LIKE :buscar1 OR p.productSku LIKE :buscar2 OR p.productBarcode LIKE :buscar3)";
            $params["buscar1"] = "%" . $buscar . "%";
            $params["buscar2"] = "%" . $buscar . "%";
            $params["buscar3"] = "%" . $buscar . "%";
        }
        if ($categoria > 0) {
            $where .= " AND p.categoriaId = :categoria";
            $params["categoria"] = $categoria;
        }
        if ($estado === "ACT" || $estado === "INA") {
            $where .= " AND p.productStatus = :estado";
            $params["estado"] = $estado;
        }
        return $where;
    }

    /**
     * Cantidad de productos que cumplen los filtros
     */
    public static function contarProductos($buscar, $categoria, $estado)
    {
        $params = array();
        $sqlstr = "SELECT COUNT(*) AS total FROM products p"
            . self::_where($buscar, $categoria, $estado, $params);
        $registro = self::obtenerUnRegistro($sqlstr, $params);
        return $registro ? intval($registro["total"]) : 0;
    }

    /**
     * Una página de productos que cumplen los filtros.
     */
    public static function getProductos($buscar, $categoria, $estado, $inicio, $cantidad)
    {
        $params = array();
        $sqlstr = "SELECT
                p.productId,
                p.productSku,
                p.productName,
                c.categoriaNombre,
                FORMAT(p.productPrice, 2) AS precio,
                p.productStock,
                p.productStatus,
                LOWER(p.productStatus) AS estadoClase,
                IF(p.productStatus = 'ACT', 'Activo', 'Inactivo') AS estadoTexto,
                IF(p.productStatus = 'ACT', 1, 0) AS activo,
                IF(p.productStock > 0, 0, 1) AS agotado,
                COALESCE(NULLIF(p.productImgUrl, ''), 'public/imgs/productos/sin-imagen.svg') AS productImgUrl
            FROM products p
            INNER JOIN categorias c ON c.categoriaId = p.categoriaId"
            . self::_where($buscar, $categoria, $estado, $params)
            . " ORDER BY p.productName LIMIT :inicio, :cantidad;";
        $params["inicio"] = intval($inicio);
        $params["cantidad"] = intval($cantidad);
        return self::obtenerRegistros($sqlstr, $params);
    }

    public static function getProductoById($productId)
    {
        $sqlstr = "SELECT p.*, c.categoriaNombre
            FROM products p
            INNER JOIN categorias c ON c.categoriaId = p.categoriaId
            WHERE p.productId = :productId;";
        return self::obtenerUnRegistro($sqlstr, array("productId" => intval($productId)));
    }

    public static function getCategorias()
    {
        $sqlstr = "SELECT categoriaId, categoriaNombre, categoriaEst
            FROM categorias ORDER BY categoriaNombre;";
        return self::obtenerRegistros($sqlstr, array());
    }

    public static function existeValor($columna, $valor, $excluirId = 0)
    {
        if (!in_array($columna, array("productSku", "productBarcode"), true)) {
            return false;
        }
        $sqlstr = "SELECT COUNT(*) AS total FROM products
            WHERE $columna = :valor AND productId <> :excluirId;";
        $registro = self::obtenerUnRegistro(
            $sqlstr,
            array("valor" => $valor, "excluirId" => intval($excluirId))
        );
        return $registro && intval($registro["total"]) > 0;
    }

    /**
     * Crea un producto.
     */
    public static function insertar($p)
    {
        $sqlstr = "INSERT INTO products
            (productSku, productBarcode, productName, productDescription, categoriaId,
             productCost, productPrice, productImgUrl, productStock, productStatus)
            VALUES
            (:sku, :barcode, :nombre, :descripcion, :categoriaId,
             :costo, :precio, :imagen, :stock, :estado);";
        return self::executeNonQuery($sqlstr, self::_params($p));
    }

    /**
     * Actualiza un producto.
     */
    public static function actualizar($productId, $p)
    {
        $sqlstr = "UPDATE products SET
                productSku = :sku,
                productBarcode = :barcode,
                productName = :nombre,
                productDescription = :descripcion,
                categoriaId = :categoriaId,
                productCost = :costo,
                productPrice = :precio,
                productImgUrl = :imagen,
                productStock = :stock,
                productStatus = :estado
            WHERE productId = :productId;";
        $params = self::_params($p);
        $params["productId"] = intval($productId);
        return self::executeNonQuery($sqlstr, $params);
    }

    /**
     * Desactiva un producto (borrado lógico).
     */
    public static function desactivar($productId)
    {
        $sqlstr = "UPDATE products SET productStatus = 'INA' WHERE productId = :productId;";
        return self::executeNonQuery($sqlstr, array("productId" => intval($productId)));
    }

    /**
     * Convierte los datos del formulario en parámetros de la consulta.
     */
    private static function _params($p)
    {
        return array(
            "sku"         => $p["productSku"],
            "barcode"     => $p["productBarcode"] === "" ? null : $p["productBarcode"],
            "nombre"      => $p["productName"],
            "descripcion" => $p["productDescription"] === "" ? null : $p["productDescription"],
            "categoriaId" => intval($p["categoriaId"]),
            "costo"       => strval($p["productCost"]),
            "precio"      => strval($p["productPrice"]),
            "imagen"      => $p["productImgUrl"] === "" ? null : $p["productImgUrl"],
            "stock"       => intval($p["productStock"]),
            "estado"      => $p["productStatus"]
        );
    }
}