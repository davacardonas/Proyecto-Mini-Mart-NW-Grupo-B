<?php
namespace Controllers;

use Dao\Cart\Cart;

/**
 * Carrito Controller
 * Muestra los productos de la carretilla del usuario, permite agregar,
 * cambiar la cantidad, quitar productos y pasar a pagar.
 * Todo se guarda en la base de datos (tabla carretilla). Al pagar se
 * guarda el pedido (tablas ordenes y ordenes_detalle) y se pasa al Checkout.
 */
class Carrito extends PublicController
{
    public function run() :void
    {
        $accion = isset($_POST["accion"]) ? $_POST["accion"] : "";

        // La carretilla se guarda por usuario, así que debe haber sesión iniciada
        if (!\Utilities\Security::isLogged()) {
            $destino = "index.php?page=Carrito";
            if ($this->isPostBack() && $accion === "agregar") {
                // Después de iniciar sesión vuelve a la página donde estaba el producto
                $destino = $this->paginaDeRegreso("index.php?page=Tienda");
            }
            \Utilities\Site::redirectTo(
                "index.php?page=Sec_Login&redirto=" . urlencode($destino)
            );
        }
        $usercod = \Utilities\Security::getUserId();

        if ($this->isPostBack()) {
            $this->procesarAccion($usercod, $accion);
            // Al agregar desde la tienda se regresa a la tienda; lo demás vuelve al carrito
            if ($accion === "agregar") {
                \Utilities\Site::redirectTo($this->paginaDeRegreso("index.php?page=Tienda"));
            }
            \Utilities\Site::redirectTo("index.php?page=Carrito");
        }

        $items = Cart::getCarretilla($usercod);
        $lineas = array();
        $subtotal = 0;
        $articulos = 0;
        foreach ($items as $item) {
            $cantidad = intval($item["crrctd"]);
            $precio = floatval($item["crrprc"]);
            $importe = $precio * $cantidad;
            $subtotal += $importe;
            $articulos += $cantidad;
            $lineas[] = array(
                "productId"     => $item["productId"],
                "productName"   => $item["productName"],
                "productImgUrl" => $item["productImgUrl"],
                "precio"        => number_format($precio, 2),
                "cantidad"      => $cantidad,
                "stock"         => intval($item["productStock"]),
                "importe"       => number_format($importe, 2)
            );
        }
        $subtotal = round($subtotal, 2);
        $isv = round($subtotal * Cart::ISV, 2);
        $total = round($subtotal + $isv, 2);

        $mensaje = isset($_SESSION["carritoMsg"]) ? $_SESSION["carritoMsg"] : "";
        unset($_SESSION["carritoMsg"]);

        $viewData = array(
            "items"     => $lineas,
            "hayItems"  => count($lineas) > 0,
            "articulos" => $articulos,
            "subtotal"  => number_format($subtotal, 2),
            "isv"       => number_format($isv, 2),
            "total"     => number_format($total, 2),
            "mensaje"   => $mensaje,
            "hayMensaje" => $mensaje !== ""
        );

        \Utilities\Site::addLink("public/css/carrito.css");
        \Views\Renderer::render("paginas/carrito", $viewData);
    }

    /**
     * Página a la que se regresa después de agregar un producto.
     * Solo se aceptan direcciones internas (index.php?page=...) para evitar
     * que alguien use el formulario para redirigir a otro sitio.
     */
    private function paginaDeRegreso($porDefecto) :string
    {
        $volver = isset($_POST["volver"]) ? $_POST["volver"] : "";
        $patron = '/^index\.php\?page=[A-Za-z0-9_.\-]+(&[A-Za-z0-9_\-]+=[A-Za-z0-9_\-%]*)*$/';
        if (preg_match($patron, $volver)) {
            return $volver;
        }
        return $porDefecto;
    }

    /**
     * Procesa los formularios: agregar, actualizar, eliminar y pagar.
     */
    private function procesarAccion($usercod, $accion) :void
    {
        $productId = isset($_POST["productId"]) ? intval($_POST["productId"]) : 0;

        if ($accion === "agregar" && $productId > 0) {
            // El aviso se muestra en la página de donde vino el producto
            $antes = Cart::getCantidadEnCarretilla($usercod, $productId);
            $guardado = Cart::agregarProducto($usercod, $productId, 1);
            $despues = Cart::getCantidadEnCarretilla($usercod, $productId);
            if (!$guardado) {
                $_SESSION["flashCarrito"] = "Este producto está agotado o ya no está disponible.";
            } elseif ($despues <= $antes) {
                $_SESSION["flashCarrito"] = "Ya tienes en el carrito todas las unidades disponibles de este producto.";
            } else {
                $_SESSION["flashCarrito"] = "Producto agregado al carrito.";
            }
        } elseif ($accion === "actualizar" && $productId > 0) {
            $cantidad = isset($_POST["cantidad"]) ? intval($_POST["cantidad"]) : 1;
            $guardada = Cart::setCantidad($usercod, $productId, $cantidad);
            if ($guardada == 0) {
                $_SESSION["carritoMsg"] = "Este producto ya no está disponible.";
            } elseif ($guardada < $cantidad) {
                $_SESSION["carritoMsg"] = "Solo hay " . $guardada . " unidades disponibles de ese producto.";
            }
        } elseif ($accion === "eliminar" && $productId > 0) {
            Cart::eliminarProducto($usercod, $productId);
        } elseif ($accion === "pagar") {
            $orderId = Cart::crearOrdenPendiente($usercod);
            if ($orderId > 0) {
                // El Checkout lee este id para cobrar el pedido guardado
                $_SESSION["pendingOrderId"] = $orderId;
                \Utilities\Site::redirectTo("index.php?page=Checkout_Checkout");
            }
            $_SESSION["carritoMsg"] = ($orderId == -1)
                ? "Algún producto no tiene stock suficiente. Ajusta las cantidades."
                : "Tu carrito está vacío.";
        }
    }
}
