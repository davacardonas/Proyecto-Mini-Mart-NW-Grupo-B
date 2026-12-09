<?php
namespace Dao\Transacciones;

use Dao\Table;

/**
 * Transacciones DAO
 * Consultas del histórico de compras (cliente y administrador).
 *
 * No se muestran los pedidos en estado PEN (pendiente), porque son
 * carritos que llegaron al checkout pero nunca se pagaron.
 */
class Transacciones extends Table
{
    /**
     * encabezado del pedido + su última transacción de PayPal.
     */
    private static function _sqlBase()
    {
        return "SELECT
                o.orderId,
                o.usercod,
                u.username,
                u.useremail,
                DATE_FORMAT(o.orderFecha, '%d/%m/%Y %h:%i %p') AS fecha,
                FORMAT(o.orderSubtotal, 2) AS subtotal,
                FORMAT(o.orderImpuesto, 2) AS impuesto,
                FORMAT(o.orderTotal, 2) AS total,
                o.orderMoneda AS moneda,
                o.orderEstado AS estado,
                LOWER(o.orderEstado) AS estadoClase,
                CASE o.orderEstado
                    WHEN 'PAG' THEN 'Pagada'
                    WHEN 'CAN' THEN 'Cancelada'
                    WHEN 'ERR' THEN 'Con error'
                    ELSE 'Pendiente'
                END AS estadoTexto,
                (SELECT COALESCE(SUM(d.odCantidad), 0)
                   FROM ordenes_detalle d WHERE d.orderId = o.orderId) AS articulos,
                t.transaccionId,
                t.txPaypalOrderId AS paypalOrderId,
                t.txCaptureId AS captureId,
                t.txEstado AS paypalEstado,
                FORMAT(t.txMonto, 2) AS montoPagado,
                t.txMoneda AS monedaPagada,
                t.txPayerEmail AS payerEmail,
                IF(t.transaccionId IS NULL, 0, 1) AS hayTransaccion
            FROM ordenes o
            INNER JOIN usuario u ON u.usercod = o.usercod
            LEFT JOIN transacciones t ON t.transaccionId = (
                SELECT MAX(t2.transaccionId) FROM transacciones t2 WHERE t2.orderId = o.orderId
            )
            WHERE o.orderEstado <> 'PEN'";
    }

    /**
     * Compras de un usuario (página Mis Compras).
     */
    public static function getHistorialPorUsuario($usercod)
    {
        $sqlstr = self::_sqlBase() . " AND o.usercod = :usercod ORDER BY o.orderFecha DESC, o.orderId DESC;";
        return self::obtenerRegistros($sqlstr, array("usercod" => $usercod));
    }

    /**
     * Compras de todos los usuarios (solo administrador).
     * @param string $estado PAG, CAN, ERR o "" para todos
     */
    public static function getTodas($estado = "")
    {
        $sqlstr = self::_sqlBase();
        $params = array();
        if (in_array($estado, array("PAG", "CAN", "ERR"), true)) {
            $sqlstr .= " AND o.orderEstado = :estado";
            $params["estado"] = $estado;
        }
        $sqlstr .= " ORDER BY o.orderFecha DESC, o.orderId DESC;";
        return self::obtenerRegistros($sqlstr, $params);
    }

    /**
     * Resumen ventas pagadas (para admin).
     */
    public static function getResumenVentas()
    {
        $sqlstr = "SELECT COUNT(*) AS cantidad, FORMAT(COALESCE(SUM(orderTotal), 0), 2) AS total
            FROM ordenes WHERE orderEstado = 'PAG';";
        return self::obtenerUnRegistro($sqlstr, array());
    }

    /**
     * 1 pedido. Si $usercod es null no se filtra por usuario.
     * Si no es null, solo devuelve el pedido cuando le pertenece a ese usuario
     */
    public static function getOrden($orderId, $usercod = null)
    {
        $sqlstr = self::_sqlBase() . " AND o.orderId = :orderId";
        $params = array("orderId" => $orderId);
        if ($usercod !== null) {
            $sqlstr .= " AND o.usercod = :usercod";
            $params["usercod"] = $usercod;
        }
        return self::obtenerUnRegistro($sqlstr . ";", $params);
    }

    /**
     * Productos de un pedido (nombre y precio del momento de la compra).
     * 
     */
    public static function getDetalle($orderId)
    {
        $sqlstr = "SELECT
                d.productId,
                d.odNombre AS nombre,
                d.odCantidad AS cantidad,
                FORMAT(d.odPrecio, 2) AS precio,
                FORMAT(d.odSubtotal, 2) AS importe,
                COALESCE(NULLIF(p.productImgUrl, ''), 'public/imgs/productos/sin-imagen.svg') AS productImgUrl
            FROM ordenes_detalle d
            LEFT JOIN products p ON p.productId = d.productId
            WHERE d.orderId = :orderId
            ORDER BY d.odNombre;";
        return self::obtenerRegistros($sqlstr, array("orderId" => $orderId));
    }
}