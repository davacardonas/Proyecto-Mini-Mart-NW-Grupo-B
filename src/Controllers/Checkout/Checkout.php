<?php

namespace Controllers\Checkout;

use Controllers\PublicController;
use Dao\Cart\Cart;

/**
 * Checkout
 * Muestra el pedido que el Carrito dejó guardado (estado PEN) y, al
 * confirmar, crea la orden en PayPal con los productos reales del pedido.
 */
class Checkout extends PublicController
{
    public function run(): void
    {
        if (!\Utilities\Security::isLogged()) {
            \Utilities\Site::redirectTo(
                "index.php?page=Sec_Login&redirto=" . urlencode("index.php?page=Carrito")
            );
        }
        $usercod = \Utilities\Security::getUserId();

        // Pedido pendiente que dejó el Carrito
        $orderId = isset($_SESSION["pendingOrderId"]) ? intval($_SESSION["pendingOrderId"]) : 0;
        $orden = $orderId > 0 ? Cart::getOrden($orderId, $usercod) : false;
        if (!$orden || $orden["orderEstado"] !== "PEN") {
            $_SESSION["carritoMsg"] = "No hay un pedido pendiente de pago. Revisa tu carrito y pulsa Pagar.";
            \Utilities\Site::redirectTo("index.php?page=Carrito");
        }

        $detalle = Cart::getOrdenDetalle($orderId);
        $error = "";

        if ($this->isPostBack()) {
            $error = $this->crearOrdenPayPal($orden, $detalle);
        }

        $lineas = array();
        foreach ($detalle as $linea) {
            $lineas[] = array(
                "productName"   => $linea["odNombre"],
                "productImgUrl" => $linea["productImgUrl"],
                "precio"        => number_format(floatval($linea["odPrecio"]), 2),
                "cantidad"      => intval($linea["odCantidad"]),
                "importe"       => number_format(floatval($linea["odSubtotal"]), 2)
            );
        }

        $viewData = array(
            "orderId"   => $orderId,
            "items"     => $lineas,
            "subtotal"  => number_format(floatval($orden["orderSubtotal"]), 2),
            "isv"       => number_format(floatval($orden["orderImpuesto"]), 2),
            "total"     => number_format(floatval($orden["orderTotal"]), 2),
            "error"     => $error,
            "hayError"  => $error !== ""
        );

        \Utilities\Site::addLink("public/css/carrito.css");
        \Views\Renderer::render("paypal/checkout", $viewData);
    }

    /**
     * Crea la orden en PayPal. Si todo sale bien redirige a PayPal y no regresa;
     * si algo falla devuelve el mensaje de error para mostrarlo en la página.
     */
    private function crearOrdenPayPal($orden, $detalle): string
    {
        $clientId = \Utilities\Context::getContextByKey("PAYPAL_CLIENT_ID");
        $clientSecret = \Utilities\Context::getContextByKey("PAYPAL_CLIENT_SECRET");
        if ($clientId === "" || $clientSecret === "") {
            return "El pago con PayPal todavía no está configurado (faltan PAYPAL_CLIENT_ID y PAYPAL_CLIENT_SECRET en parameters.env).";
        }

        // PayPal no acepta Lempiras: se cobra en dólares con la tasa de parameters.env
        $tasa = floatval(\Utilities\Context::getContextByKey("USD_RATE"));
        if ($tasa <= 0) {
            $tasa = 26.5;
        }

        $base = $this->urlBase();
        $PayPalOrder = new \Utilities\Paypal\PayPalOrder(
            (string) $orden["orderId"],
            $base . "/index.php?page=Checkout_Error",
            $base . "/index.php?page=Checkout_Accept"
        );
        foreach ($detalle as $linea) {
            $unitario = max(0.01, round(floatval($linea["odPrecio"]) / $tasa, 2));
            $impuesto = round($unitario * Cart::ISV, 2);
            $PayPalOrder->addItem(
                mb_substr($linea["odNombre"], 0, 120),
                "",
                "P" . $linea["productId"],
                $unitario,
                $impuesto,
                intval($linea["odCantidad"]),
                "PHYSICAL_GOODS"
            );
        }

        $ambiente = strtoupper(\Utilities\Context::getContextByKey("PAYPAL_CLIENT_ENV")) === "PROD"
            ? "live" : "sandbox";
        $PayPalRestApi = new \Utilities\PayPal\PayPalRestApi($clientId, $clientSecret, $ambiente);
        if ($PayPalRestApi->getAccessToken() == null) {
            return "PayPal rechazó las credenciales. Revisa PAYPAL_CLIENT_ID y PAYPAL_CLIENT_SECRET.";
        }
        $response = $PayPalRestApi->createOrder($PayPalOrder);
        if (!is_object($response) || !isset($response->id) || !isset($response->links)) {
            return "No se pudo crear la orden en PayPal. Intenta de nuevo.";
        }

        $_SESSION["orderid"] = $response->id;
        Cart::setPaypalOrderId($orden["orderId"], $response->id);
        foreach ($response->links as $link) {
            if ($link->rel == "approve") {
                \Utilities\Site::redirectTo($link->href);
            }
        }
        return "PayPal no devolvió el enlace para aprobar el pago.";
    }

    /**
     * Dirección del sitio (http://host/carpeta) para los retornos de PayPal.
     */
    private function urlBase(): string
    {
        $https = !empty($_SERVER["HTTPS"]) && $_SERVER["HTTPS"] !== "off";
        $host = isset($_SERVER["HTTP_HOST"]) ? $_SERVER["HTTP_HOST"] : "localhost";
        $dir = trim(\Utilities\Context::getContextByKey("BASE_DIR"), "/");
        return ($https ? "https" : "http") . "://" . $host . ($dir !== "" ? "/" . $dir : "");
    }
}
