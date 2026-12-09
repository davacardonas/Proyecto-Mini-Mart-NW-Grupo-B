<?php

namespace Controllers\Checkout;

use Controllers\PrivateController;
use Dao\Cart\Cart;

/**
 * Accept
 * PayPal regresa aquí después de que el cliente aprueba el pago. Se captura
 * el cobro, se marca el pedido como pagado, se descuenta el stock y se vacía
 * del carrito lo que se pagó.
 */
class Accept extends PrivateController
{
    public function run(): void
    {
        $dataview = array(
            "pagado"   => false,
            "mensaje"  => "No hay ningún pago por confirmar.",
            "orderId"  => "",
            "total"    => ""
        );

        $token = isset($_GET["token"]) ? $_GET["token"] : "";
        $sessionToken = isset($_SESSION["orderid"]) ? $_SESSION["orderid"] : "";
        $orderId = isset($_SESSION["pendingOrderId"]) ? intval($_SESSION["pendingOrderId"]) : 0;

        if (\Utilities\Security::isLogged() && $token !== "" && $token === $sessionToken && $orderId > 0) {
            $usercod = \Utilities\Security::getUserId();
            $orden = Cart::getOrden($orderId, $usercod);
            if ($orden && $orden["orderEstado"] === "PEN" && $orden["paypalOrderId"] === $token) {
                $PayPalRestApi = new \Utilities\PayPal\PayPalRestApi(
                    \Utilities\Context::getContextByKey("PAYPAL_CLIENT_ID"),
                    \Utilities\Context::getContextByKey("PAYPAL_CLIENT_SECRET"),
                    strtoupper(\Utilities\Context::getContextByKey("PAYPAL_CLIENT_ENV")) === "PROD" ? "live" : "sandbox"
                );
                $PayPalRestApi->getAccessToken();
                $result = $PayPalRestApi->captureOrder($token);
                $this->guardarResultado($dataview, $orden, $usercod, $token, $result);
            } elseif ($orden && $orden["orderEstado"] === "PAG") {
                $dataview["pagado"] = true;
                $dataview["mensaje"] = "Este pedido ya estaba pagado.";
                $dataview["orderId"] = $orderId;
                $dataview["total"] = number_format(floatval($orden["orderTotal"]), 2);
            }
        }

        $dataview["hayPago"] = $dataview["pagado"];
        $dataview["sinPago"] = !$dataview["pagado"];
        \Utilities\Site::addLink("public/css/carrito.css");
        \Views\Renderer::render("paypal/accept", $dataview);
    }

    private function guardarResultado(&$dataview, $orden, $usercod, $token, $result): void
    {
        $estado = (is_object($result) && isset($result->status)) ? $result->status : "ERROR";
        $captura = null;
        if (is_object($result) && isset($result->purchase_units[0]->payments->captures[0])) {
            $captura = $result->purchase_units[0]->payments->captures[0];
        }
        // Un pago puede quedar "COMPLETED" en la orden pero la captura rechazada
        if ($captura !== null && isset($captura->status) && $captura->status !== "COMPLETED") {
            $estado = $captura->status;
        }
        $monto = ($captura !== null && isset($captura->amount->value)) ? $captura->amount->value : 0;
        $moneda = ($captura !== null && isset($captura->amount->currency_code)) ? $captura->amount->currency_code : "USD";
        $captureId = ($captura !== null && isset($captura->id)) ? $captura->id : null;
        $payerEmail = (is_object($result) && isset($result->payer->email_address)) ? $result->payer->email_address : null;
        $payerId = (is_object($result) && isset($result->payer->payer_id)) ? $result->payer->payer_id : null;

        Cart::registrarPago(
            $orden["orderId"],
            $usercod,
            $token,
            $captureId,
            $estado,
            $monto,
            $moneda,
            $payerEmail,
            $payerId,
            json_encode($result)
        );

        if ($estado === "COMPLETED") {
            unset($_SESSION["pendingOrderId"]);
            unset($_SESSION["orderid"]);
            $dataview["pagado"] = true;
            $dataview["mensaje"] = "¡Gracias por tu compra! Tu pago fue recibido.";
            $dataview["orderId"] = $orden["orderId"];
            $dataview["total"] = number_format(floatval($orden["orderTotal"]), 2);
        } else {
            $dataview["mensaje"] = "PayPal no pudo completar el pago (" . $estado . "). Tu carrito sigue guardado.";
        }
    }
}
