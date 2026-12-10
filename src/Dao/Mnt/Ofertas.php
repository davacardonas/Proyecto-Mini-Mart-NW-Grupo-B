<?php
namespace Dao\Mnt;

use Dao\Table;

/**
 * Mantenimiento de Ofertas (solo administrador)
 *
 * Una oferta es un precio especial de un producto entre dos fechas.
 * Su situación se calcula con la fecha actual:
 *   Vigente-> activa y hoy está entre inicio y fin
 *   Programada-> activa pero todavía no empieza
 *   Vencida-> activa pero ya terminó
 *   Inactiva-> desactivada por el administrador
 */
class Ofertas extends Table
{
    /**
     * Expresión SQL que calcula la situación de la oferta.
     */
    private static function _situacion()
    {
        return "CASE
                WHEN o.ofertaEst <> 'ACT' THEN 'INA'
                WHEN NOW() < o.ofertaInicio THEN 'PRO'
                WHEN NOW() > o.ofertaFin THEN 'VEN'
                ELSE 'VIG'
            END";
    }

    /**
     * Ofertas filtradas por situación.
     */
    public static function getOfertas($situacion = "")
    {
        $sqlstr = "SELECT * FROM (
                SELECT
                    o.ofertaId,
                    o.productId,
                    p.productSku,
                    p.productName,
                    FORMAT(p.productPrice, 2) AS precioNormal,
                    FORMAT(o.ofertaPrecio, 2) AS precioOferta,
                    ROUND(100 - (o.ofertaPrecio * 100 / NULLIF(p.productPrice, 0)), 0) AS descuento,
                    DATE_FORMAT(o.ofertaInicio, '%d/%m/%Y %h:%i %p') AS inicio,
                    DATE_FORMAT(o.ofertaFin, '%d/%m/%Y %h:%i %p') AS fin,
                    o.ofertaInicio,
                    o.ofertaEst,
                    " . self::_situacion() . " AS situacion
                FROM ofertas o
                INNER JOIN products p ON p.productId = o.productId
            ) t";
        $params = array();
        if (in_array($situacion, array("VIG", "PRO", "VEN", "INA"), true)) {
            $sqlstr .= " WHERE t.situacion = :situacion";
            $params["situacion"] = $situacion;
        }
        $sqlstr .= " ORDER BY FIELD(t.situacion, 'VIG', 'PRO', 'VEN', 'INA'), t.ofertaInicio DESC;";
        return self::obtenerRegistros($sqlstr, $params);
    }

    public static function getOfertaById($ofertaId)
    {
        $sqlstr = "SELECT o.*, p.productName, p.productPrice,
                DATE_FORMAT(o.ofertaInicio, '%Y-%m-%dT%H:%i') AS inicioInput,
                DATE_FORMAT(o.ofertaFin, '%Y-%m-%dT%H:%i') AS finInput
            FROM ofertas o
            INNER JOIN products p ON p.productId = o.productId
            WHERE o.ofertaId = :ofertaId;";
        return self::obtenerUnRegistro($sqlstr, array("ofertaId" => intval($ofertaId)));
    }

    public static function getProductos()
    {
        $sqlstr = "SELECT productId, productSku, productName, productPrice
            FROM products WHERE productStatus = 'ACT' ORDER BY productName;";
        return self::obtenerRegistros($sqlstr, array());
    }

    /**
     * Un producto activo (para validar el precio de la oferta).
     */
    public static function getProducto($productId)
    {
        $sqlstr = "SELECT productId, productName, productPrice
            FROM products WHERE productId = :productId AND productStatus = 'ACT';";
        return self::obtenerUnRegistro($sqlstr, array("productId" => intval($productId)));
    }

    public static function getOfertaCruzada($productId, $inicio, $fin, $excluirId = 0)
    {
        $sqlstr = "SELECT ofertaId,
                DATE_FORMAT(ofertaInicio, '%d/%m/%Y') AS inicio,
                DATE_FORMAT(ofertaFin, '%d/%m/%Y') AS fin
            FROM ofertas
            WHERE productId = :productId
              AND ofertaEst = 'ACT'
              AND ofertaId <> :excluirId
              AND ofertaInicio < :fin
              AND ofertaFin > :inicio
            LIMIT 1;";
        return self::obtenerUnRegistro($sqlstr, array(
            "productId" => intval($productId),
            "excluirId" => intval($excluirId),
            "inicio" => $inicio,
            "fin" => $fin
        ));
    }

    public static function insertar($o)
    {
        $sqlstr = "INSERT INTO ofertas (productId, ofertaPrecio, ofertaInicio, ofertaFin, ofertaEst)
            VALUES (:productId, :precio, :inicio, :fin, :estado);";
        return self::executeNonQuery($sqlstr, self::_params($o));
    }

    public static function actualizar($ofertaId, $o)
    {
        $sqlstr = "UPDATE ofertas SET
                productId = :productId,
                ofertaPrecio = :precio,
                ofertaInicio = :inicio,
                ofertaFin = :fin,
                ofertaEst = :estado
            WHERE ofertaId = :ofertaId;";
        $params = self::_params($o);
        $params["ofertaId"] = intval($ofertaId);
        return self::executeNonQuery($sqlstr, $params);
    }

    public static function desactivar($ofertaId)
    {
        $sqlstr = "UPDATE ofertas SET ofertaEst = 'INA' WHERE ofertaId = :ofertaId;";
        return self::executeNonQuery($sqlstr, array("ofertaId" => intval($ofertaId)));
    }

    private static function _params($o)
    {
        return array(
            "productId" => intval($o["productId"]),
            "precio" => strval($o["ofertaPrecio"]),
            "inicio" => $o["inicioDb"],
            "fin" => $o["finDb"],
            "estado" => $o["ofertaEst"]
        );
    }
}