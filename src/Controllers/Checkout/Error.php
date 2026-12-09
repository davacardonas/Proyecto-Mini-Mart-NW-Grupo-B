<?php

namespace Controllers\Checkout;

use Controllers\PrivateController;
use Dao\Cart\Cart;

/**
 * Error
 * PayPal regresa aquí cuando el cliente cancela el pago.
 * El pedido pasa a cancelado, pero el carrito se conserva.
 */
class Error extends PrivateController
{
    public function run(): void
    {
        if (\Utilities\Security::isLogged()) {
            $orderId = isset($_SESSION["pendingOrderId"]) ? intval($_SESSION["pendingOrderId"]) : 0;
            if ($orderId > 0) {
                Cart::cambiarEstadoOrden($orderId, \Utilities\Security::getUserId(), "CAN");
                unset($_SESSION["pendingOrderId"]);
            }
        }
        unset($_SESSION["orderid"]);
        \Utilities\Site::addLink("public/css/carrito.css");
        \Views\Renderer::render("paypal/error", array());
    }
}
