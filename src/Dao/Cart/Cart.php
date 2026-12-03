<?php

namespace Dao\Cart;

class Cart extends \Dao\Table
{
    public static function getProductosDisponibles()
    {
        $sqlAllProductosActivos = "SELECT * from products where productStatus in ('ACT');";
        $productosDisponibles = self::obtenerRegistros($sqlAllProductosActivos, array());

        //Sacar el stock de productos con carretilla autorizada
        $deltaAutorizada = \Utilities\Cart\CartFns::getAuthTimeDelta();
        $sqlCarretillaAutorizada = "select productId, sum(crrctd) as reserved
            from carretilla where TIME_TO_SEC(TIMEDIFF(now(), crrfching)) <= :delta
            group by productId;";
        $prodsCarretillaAutorizada = self::obtenerRegistros(
            $sqlCarretillaAutorizada,
            array("delta" => $deltaAutorizada)
        );
        //Sacar el stock de productos con carretilla no autorizada
        $deltaNAutorizada = \Utilities\Cart\CartFns::getUnAuthTimeDelta();
        $sqlCarretillaNAutorizada = "select productId, sum(crrctd) as reserved
            from carretillaanon where TIME_TO_SEC(TIMEDIFF(now(), crrfching)) <= :delta
            group by productId;";
        $prodsCarretillaNAutorizada = self::obtenerRegistros(
            $sqlCarretillaNAutorizada,
            array("delta" => $deltaNAutorizada)
        );
        $productosCurados = array();
        foreach ($productosDisponibles as $producto) {
            if (!isset($productosCurados[$producto["productId"]])) {
                $productosCurados[$producto["productId"]] = $producto;
            }
        }
        foreach ($prodsCarretillaAutorizada as $producto) {
            if (isset($productosCurados[$producto["productId"]])) {
                $productosCurados[$producto["productId"]]["productStock"] -= $producto["reserved"];
            }
        }
        foreach ($prodsCarretillaNAutorizada as $producto) {
            if (isset($productosCurados[$producto["productId"]])) {
                $productosCurados[$producto["productId"]]["productStock"] -= $producto["reserved"];
            }
        }
        $productosDisponibles = null;
        $prodsCarretillaAutorizada = null;
        $prodsCarretillaNAutorizada = null;
        return $productosCurados;
    }

    public static function getProductoDisponible($productId)
    {
        $sqlAllProductosActivos = "SELECT * from products where productStatus in ('ACT') and productId=:productId;";
        $productosDisponibles = self::obtenerRegistros($sqlAllProductosActivos, array("productId" => $productId));

        //Sacar el stock de productos con carretilla autorizada
        $deltaAutorizada = \Utilities\Cart\CartFns::getAuthTimeDelta();
        $sqlCarretillaAutorizada = "select productId, sum(crrctd) as reserved
            from carretilla where productId=:productId and TIME_TO_SEC(TIMEDIFF(now(), crrfching)) <= :delta
            group by productId;";
        $prodsCarretillaAutorizada = self::obtenerRegistros(
            $sqlCarretillaAutorizada,
            array("productId" => $productId, "delta" => $deltaAutorizada)
        );
        //Sacar el stock de productos con carretilla no autorizada
        $deltaNAutorizada = \Utilities\Cart\CartFns::getUnAuthTimeDelta();
        $sqlCarretillaNAutorizada = "select productId, sum(crrctd) as reserved
            from carretillaanon where productId = :productId and TIME_TO_SEC(TIMEDIFF(now(), crrfching)) <= :delta
            group by productId;";
        $prodsCarretillaNAutorizada = self::obtenerRegistros(
            $sqlCarretillaNAutorizada,
            array("productId" => $productId, "delta" => $deltaNAutorizada)
        );
        $productosCurados = array();
        foreach ($productosDisponibles as $producto) {
            if (!isset($productosCurados[$producto["productId"]])) {
                $productosCurados[$producto["productId"]] = $producto;
            }
        }
        foreach ($prodsCarretillaAutorizada as $producto) {
            if (isset($productosCurados[$producto["productId"]])) {
                $productosCurados[$producto["productId"]]["productStock"] -= $producto["reserved"];
            }
        }
        foreach ($prodsCarretillaNAutorizada as $producto) {
            if (isset($productosCurados[$producto["productId"]])) {
                $productosCurados[$producto["productId"]]["productStock"] -= $producto["reserved"];
            }
        }
        $productosDisponibles = null;
        $prodsCarretillaAutorizada = null;
        $prodsCarretillaNAutorizada = null;
        return $productosCurados;
    }

    public static function getProducto($productId)
    {
        $sqlAllProductosActivos = "SELECT * from products where productId=:productId;";
        $productosDisponibles = self::obtenerRegistros($sqlAllProductosActivos, array("productId" => $productId));
        return $productosDisponibles;
    }

    // =====================================================================
    //  Carretilla del usuario (tabla carretilla)
    // =====================================================================

    /** ISV aplicado en la carretilla y en la orden */
    const ISV = 0.15;

    /**
     * Productos de la carretilla de un usuario.
     * crrprc es el precio unitario con el que se agregó el producto.
     */
    public static function getCarretilla($usercod)
    {
        $sqlstr = "SELECT c.productId, p.productName, p.productStock,
                COALESCE(NULLIF(p.productImgUrl, ''), 'public/imgs/productos/sin-imagen.svg') AS productImgUrl,
                c.crrctd, c.crrprc
            FROM carretilla c
            INNER JOIN products p ON p.productId = c.productId
            WHERE c.usercod = :usercod
            ORDER BY c.crrfching, p.productName;";
        return self::obtenerRegistros($sqlstr, array("usercod" => intval($usercod)));
    }

    /**
     * Agrega un producto a la carretilla (o suma la cantidad si ya estaba).
     * Usa el precio de oferta vigente si existe. No pasa del stock disponible.
     * Devuelve true si se guardó.
     */
    public static function agregarProducto($usercod, $productId, $cantidad = 1)
    {
        $cantidad = max(1, intval($cantidad));
        $sqlProducto = "SELECT p.productStock,
                COALESCE((SELECT MIN(o.ofertaPrecio) FROM ofertas o
                          WHERE o.productId = p.productId AND o.ofertaEst = 'ACT'
                          AND NOW() BETWEEN o.ofertaInicio AND o.ofertaFin),
                         p.productPrice) AS precio
            FROM products p
            WHERE p.productId = :productId AND p.productStatus = 'ACT';";
        $producto = self::obtenerUnRegistro($sqlProducto, array("productId" => intval($productId)));
        if (!$producto || intval($producto["productStock"]) < 1) {
            return false;
        }
        $stock = intval($producto["productStock"]);
        $precio = (string) $producto["precio"];

        $sqlstr = "INSERT INTO carretilla (usercod, productId, crrctd, crrprc, crrfching)
            VALUES (:usercod, :productId, LEAST(:cantidad, :stock), :precio, NOW())
            ON DUPLICATE KEY UPDATE
                crrctd = LEAST(crrctd + :cantidad2, :stock2),
                crrprc = :precio2,
                crrfching = NOW();";
        return self::executeNonQuery($sqlstr, array(
            "usercod"   => intval($usercod),
            "productId" => intval($productId),
            "cantidad"  => $cantidad,
            "stock"     => $stock,
            "precio"    => $precio,
            "cantidad2" => $cantidad,
            "stock2"    => $stock,
            "precio2"   => $precio
        ));
    }

    /**
     * Cambia la cantidad de un producto ya agregado (mínimo 1, máximo el stock).
     * Devuelve la cantidad que quedó guardada, o 0 si no se pudo.
     */
    public static function setCantidad($usercod, $productId, $cantidad)
    {
        $producto = self::obtenerUnRegistro(
            "SELECT productStock FROM products WHERE productId = :productId AND productStatus = 'ACT';",
            array("productId" => intval($productId))
        );
        if (!$producto || intval($producto["productStock"]) < 1) {
            return 0;
        }
        $cantidad = min(max(1, intval($cantidad)), intval($producto["productStock"]));
        $sqlstr = "UPDATE carretilla SET crrctd = :cantidad, crrfching = NOW()
            WHERE usercod = :usercod AND productId = :productId;";
        self::executeNonQuery($sqlstr, array(
            "cantidad"  => $cantidad,
            "usercod"   => intval($usercod),
            "productId" => intval($productId)
        ));
        return $cantidad;
    }

    /**
     * Cantidad que el usuario tiene de un producto en su carretilla (0 si no está).
     */
    public static function getCantidadEnCarretilla($usercod, $productId)
    {
        $registro = self::obtenerUnRegistro(
            "SELECT crrctd FROM carretilla WHERE usercod = :usercod AND productId = :productId;",
            array("usercod" => intval($usercod), "productId" => intval($productId))
        );
        return $registro ? intval($registro["crrctd"]) : 0;
    }

    public static function eliminarProducto($usercod, $productId)
    {
        $sqlstr = "DELETE FROM carretilla WHERE usercod = :usercod AND productId = :productId;";
        return self::executeNonQuery($sqlstr, array(
            "usercod"   => intval($usercod),
            "productId" => intval($productId)
        ));
    }

    // =====================================================================
    //  Pedido (tablas ordenes y ordenes_detalle)
    // =====================================================================

    /**
     * Guarda la carretilla como pedido en estado PEN (pendiente de pago).
     * Si el usuario ya tiene un pedido PEN sin pagar iniciado en PayPal lo
     * actualiza en vez de crear otro, así no se duplican pedidos al volver
     * al carrito y presionar Pagar otra vez.
     * La carretilla NO se vacía aquí: se vacía cuando el pago se confirma.
     *
     * @return int orderId del pedido, 0 si la carretilla está vacía,
     *             -1 si algún producto ya no tiene stock suficiente.
     */
    public static function crearOrdenPendiente($usercod)
    {
        $usercod = intval($usercod);
        $items = self::getCarretilla($usercod);
        if (count($items) == 0) {
            return 0;
        }
        $subtotal = 0;
        foreach ($items as $item) {
            if (intval($item["crrctd"]) > intval($item["productStock"])) {
                return -1;
            }
            $subtotal += floatval($item["crrprc"]) * intval($item["crrctd"]);
        }
        $subtotal = round($subtotal, 2);
        $isv = round($subtotal * self::ISV, 2);
        $total = round($subtotal + $isv, 2);

        $conn = self::getConn();
        try {
            $conn->beginTransaction();
            $existente = self::obtenerUnRegistro(
                "SELECT orderId FROM ordenes
                 WHERE usercod = :usercod AND orderEstado = 'PEN' AND paypalOrderId IS NULL
                 ORDER BY orderId DESC LIMIT 1;",
                array("usercod" => $usercod)
            );
            if ($existente) {
                $orderId = intval($existente["orderId"]);
                self::executeNonQuery(
                    "UPDATE ordenes SET orderFecha = NOW(), orderSubtotal = :subtotal,
                        orderImpuesto = :isv, orderTotal = :total
                     WHERE orderId = :orderId;",
                    array("subtotal" => (string) $subtotal, "isv" => (string) $isv,
                          "total" => (string) $total, "orderId" => $orderId)
                );
                self::executeNonQuery(
                    "DELETE FROM ordenes_detalle WHERE orderId = :orderId;",
                    array("orderId" => $orderId)
                );
            } else {
                self::executeNonQuery(
                    "INSERT INTO ordenes (usercod, orderFecha, orderSubtotal, orderImpuesto, orderTotal, orderEstado)
                     VALUES (:usercod, NOW(), :subtotal, :isv, :total, 'PEN');",
                    array("usercod" => $usercod, "subtotal" => (string) $subtotal,
                          "isv" => (string) $isv, "total" => (string) $total)
                );
                $orderId = intval($conn->lastInsertId());
            }
            foreach ($items as $item) {
                self::executeNonQuery(
                    "INSERT INTO ordenes_detalle (orderId, productId, odNombre, odCantidad, odPrecio)
                     VALUES (:orderId, :productId, :nombre, :cantidad, :precio);",
                    array(
                        "orderId"   => $orderId,
                        "productId" => intval($item["productId"]),
                        "nombre"    => $item["productName"],
                        "cantidad"  => intval($item["crrctd"]),
                        "precio"    => (string) $item["crrprc"]
                    )
                );
            }
            $conn->commit();
            return $orderId;
        } catch (\Exception $ex) {
            if ($conn->inTransaction()) {
                $conn->rollBack();
            }
            throw $ex;
        }
    }

    // =====================================================================
    //  Consulta y cierre del pedido (usadas por el Checkout)
    // =====================================================================

    /**
     * Pedido de un usuario (solo devuelve pedidos que le pertenecen).
     */
    public static function getOrden($orderId, $usercod)
    {
        return self::obtenerUnRegistro(
            "SELECT * FROM ordenes WHERE orderId = :orderId AND usercod = :usercod;",
            array("orderId" => intval($orderId), "usercod" => intval($usercod))
        );
    }

    /**
     * Líneas de un pedido con el precio y nombre guardados al momento de pagar.
     */
    public static function getOrdenDetalle($orderId)
    {
        $sqlstr = "SELECT d.productId, d.odNombre, d.odCantidad, d.odPrecio, d.odSubtotal,
                COALESCE(NULLIF(p.productImgUrl, ''), 'public/imgs/productos/sin-imagen.svg') AS productImgUrl
            FROM ordenes_detalle d
            INNER JOIN products p ON p.productId = d.productId
            WHERE d.orderId = :orderId
            ORDER BY d.odNombre;";
        return self::obtenerRegistros($sqlstr, array("orderId" => intval($orderId)));
    }

    /**
     * Guarda el id que PayPal le dio al pedido.
     */
    public static function setPaypalOrderId($orderId, $paypalOrderId)
    {
        return self::executeNonQuery(
            "UPDATE ordenes SET paypalOrderId = :paypalOrderId WHERE orderId = :orderId AND orderEstado = 'PEN';",
            array("paypalOrderId" => (string) $paypalOrderId, "orderId" => intval($orderId))
        );
    }

    /**
     * Cambia el estado de un pedido que sigue pendiente (CAN = cancelado, ERR = error).
     */
    public static function cambiarEstadoOrden($orderId, $usercod, $estado)
    {
        return self::executeNonQuery(
            "UPDATE ordenes SET orderEstado = :estado
             WHERE orderId = :orderId AND usercod = :usercod AND orderEstado = 'PEN';",
            array("estado" => (string) $estado, "orderId" => intval($orderId), "usercod" => intval($usercod))
        );
    }

    /**
     * Registra la respuesta de PayPal en transacciones. Si el pago quedó
     * COMPLETED: marca el pedido como PAG, descuenta el stock y saca de la
     * carretilla los productos que se pagaron. Todo en una sola transacción.
     * Si el pedido ya no está pendiente (por ejemplo al refrescar la página)
     * no hace nada y devuelve false.
     */
    public static function registrarPago(
        $orderId, $usercod, $paypalOrderId, $captureId, $estado,
        $monto, $moneda, $payerEmail, $payerId, $respuestaJson
    ) {
        $orderId = intval($orderId);
        $usercod = intval($usercod);
        $orden = self::getOrden($orderId, $usercod);
        if (!$orden || $orden["orderEstado"] !== "PEN") {
            return false;
        }
        $conn = self::getConn();
        try {
            $conn->beginTransaction();
            self::executeNonQuery(
                "INSERT INTO transacciones (orderId, usercod, txProveedor, txPaypalOrderId, txCaptureId,
                        txEstado, txMonto, txMoneda, txPayerEmail, txPayerId, txRespuesta, txFecha)
                 VALUES (:orderId, :usercod, 'PAYPAL', :paypalOrderId, :captureId,
                        :estado, :monto, :moneda, :payerEmail, :payerId, :respuesta, NOW());",
                array(
                    "orderId" => $orderId, "usercod" => $usercod,
                    "paypalOrderId" => (string) $paypalOrderId, "captureId" => $captureId,
                    "estado" => (string) $estado, "monto" => (string) $monto, "moneda" => (string) $moneda,
                    "payerEmail" => $payerEmail, "payerId" => $payerId, "respuesta" => $respuestaJson
                )
            );
            if ($estado === "COMPLETED") {
                self::executeNonQuery(
                    "UPDATE ordenes SET orderEstado = 'PAG' WHERE orderId = :orderId;",
                    array("orderId" => $orderId)
                );
                self::executeNonQuery(
                    "UPDATE products p
                     INNER JOIN ordenes_detalle d ON d.productId = p.productId
                     SET p.productStock = GREATEST(p.productStock - d.odCantidad, 0)
                     WHERE d.orderId = :orderId;",
                    array("orderId" => $orderId)
                );
                self::executeNonQuery(
                    "DELETE c FROM carretilla c
                     INNER JOIN ordenes_detalle d ON d.productId = c.productId
                     WHERE d.orderId = :orderId AND c.usercod = :usercod;",
                    array("orderId" => $orderId, "usercod" => $usercod)
                );
            } else {
                self::executeNonQuery(
                    "UPDATE ordenes SET orderEstado = 'ERR' WHERE orderId = :orderId;",
                    array("orderId" => $orderId)
                );
            }
            $conn->commit();
            return true;
        } catch (\Exception $ex) {
            if ($conn->inTransaction()) {
                $conn->rollBack();
            }
            throw $ex;
        }
    }

    /**
     * Total de unidades que el usuario tiene en su carretilla (para el contador del encabezado).
     */
    public static function getTotalArticulos($usercod)
    {
        $registro = self::obtenerUnRegistro(
            "SELECT COALESCE(SUM(crrctd), 0) AS total FROM carretilla WHERE usercod = :usercod;",
            array("usercod" => intval($usercod))
        );
        return $registro ? intval($registro["total"]) : 0;
    }

}
